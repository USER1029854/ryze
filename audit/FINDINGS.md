# Ryze Protocol — security audit findings

Scope: the 17 in‑scope contracts of the Ryze deployment on Base (target pool `0x40F3…`
and its full trust graph), audited **as configured** at block ~50.07M (2026‑08‑17).
Method: mechanical entry‑point enumeration (`ENTRYPOINTS.md`), empirical guard
classification by `eth_call` from an unprivileged sender, live config/state reads, real
transaction tracing, and decompilation. Attacker model: hostile, unprivileged,
flash‑loan‑funded, many addresses, atomic multi‑step, patient.

---

## Verdict

**No economic exploit and no unauthorized‑access defect is demonstrable on the on‑chain
surface that could be recovered and simulated.** Every value‑moving and privilege‑granting
entry point is gated, and each gate was confirmed to reject an arbitrary caller by
simulation (see `ENTRYPOINTS.md`; compositions in `STATE_DEPENDENCY_MAP.md`).

This is **not** a clean bill of health. The system's safety rests on two things this audit
**could not verify from the chain**, stated as boundaries below. A reader should treat the
"no finding" result as scoped to the recoverable on‑chain logic, not to the whole system.

---

## The system on its own terms (what has to stay true)

Ryze is an **oracle‑priced multi‑asset venue**, not a constant‑product AMM. A swap exchanges
reserves at a price delivered by **Pyth Lazer** (off‑chain signed, pull‑based), *not* at a
price derived from the pool's own reserves. Consequences that shape the threat model:

- There is **no reserve‑based slippage**. A swap of any size clears at the oracle price. The
  only things bounding how much value a single (correct‑oracle) swap can move are the
  configured **50 % deviation cap**, the **~60 s staleness window**, the **per‑window
  session limits**, and the Pyth Lazer confidence interval — *not* an AMM curve.
- Therefore the invariant "honest users aren't robbed" reduces almost entirely to **"the
  oracle price is honest and fresh"** plus **"only fairly‑priced swaps/redemptions execute."**
- All LP (100 % of supply) is custodied in the staking contract; LP is not freely
  obtainable by an outsider (initial mint is `totalSupply==0`‑gated; further liquidity is
  router/intent‑mediated). This closes most "get LP → redeem for more" paths to an
  unprivileged attacker *today*.

Power: a **single EOA `0x0A2C…` (an EIP‑7702 MetaMask account) owns/administers every
contract** — pool, factory, routers, oracle, oracle‑managers, price stores, registries,
staking. This is total centralization, but it is **out of scope** per the engagement's
exclusion of "a privileged party misusing their own legitimate powers." It is recorded in
`state/authority_state.md`; it is the system's dominant trust assumption even though it is
not a "finding."

---

## Boundaries — where a clean on‑chain result does NOT imply safety

These are the places a real defect could live that this audit **cannot rule out**, because
the relevant code is either off‑chain or not recoverable from the unverified bytecode.

### B1 — Oracle price‑signature verification path (unverifiable; highest concern)
The swap price comes from `PythLazerPriceOracle 0x379d`, which ingests signed Pyth Lazer
updates via `0xb5db2d78` and is consulted during pricing. heimdall **could not recover the
verification logic** of that function (it is cryptography‑heavy; the decompiled body is
artifacts). I confirmed only that it reads Pyth Lazer's `verification_fee()` and enforces a
~60 s staleness bound; I could **not** confirm that it actually calls Pyth Lazer's
`verifyUpdate` (signature check), nor how it binds feed‑id → asset, nor how it enforces the
confidence interval. **If that verification is weak or missing, an attacker who can present
crafted "price" bytes mis‑prices every swap and drains the pool at will** (no slippage
bounds it beyond the 50 % deviation cap). *What would make this real:* the update path
trusting attacker‑supplied price fields not bound to a valid Pyth Lazer signature. *What
bounds it if verification is correct:* Pyth Lazer's signer set + 60 s staleness + 50 %
deviation. **This is the single most important thing to verify against Ryze's real source.**

### B2 — Off‑chain Pyth Lazer itself (inherited third‑party trust)
Even with correct on‑chain verification, prices are only as honest as Pyth Lazer's publisher
network and the 4 on‑chain **trusted signers** (`0xfe2BB86a…`, `0xf813EF84…`, `0x0931A32d…`,
`0x408c0495…`, all owner‑set). Whether those are genuine Pyth Lazer keys or owner‑controlled
keys is not determinable on‑chain (`state/config_state.md`, `UNRESOLVED.md`). If they are
owner‑controlled, "oracle price" collapses to "owner‑signed price," and the venue can be
priced arbitrarily — the classic *separate‑key‑permitted‑to‑price‑cheaply* drain vector,
realised through an ordinary swap. Confirming signer provenance is a prerequisite to any
"prices are trustworthy" claim.

### B3 — Swap / join / withdraw arithmetic (unverifiable)
The pool's swap, initial‑mint, and `0x7a0bcd2b` withdraw bodies are **not recoverable** by
heimdall (mangled). Repetition/rounding analysis (does splitting a swap or a redemption beat
one call?) therefore **cannot be completed from bytecode**. The join↔withdraw round‑trip is
the natural place a valuation‑rounding bug would live; I can state the surface but not
confirm or deny a bug. This requires Ryze's real source or a forked‑state differential test
with the real signed‑price fixtures.

### B4 — Router intent signatures (unverifiable)
`MultiHopRouter 0x8e20` executes EIP‑712 signed intents (`swapNonces`/`joinNonces`,
`DeadlineExceeded`, `InvalidNonce`). The nonce/domain‑separator/replay logic is not
recoverable. Swaps are self‑referential (funds in and out to the same trader), so intent
replay has limited upside, but cross‑pool/cross‑chain replay or nonce reuse cannot be ruled
out from bytecode.

---

## Candidates examined and rejected (with the kill reasoning)

| Candidate | Why it is not a finding |
|---|---|
| **Direct pool swap/burn/mint by an outsider** | `327d4ca5`, `25454dc7`, `a8619732`, `73626108`, `e30bc40a`, `burnLPTokens` all revert `InvalidAuth()` for both an arbitrary caller **and** the owner (simulated) — reachable only by the authorized router. No missing guard. |
| **`resetSession` reachable by anyone** (`0xa0ec0e57`, SharedComponent) | Resets a per‑session accumulator. `getSession(pool,user)` is keyed by (pool, **user**), so the reset affects the caller's own session; the per‑window cap it governs is per‑user and thus **Sybil‑equivalent** regardless of reset. No disproportionate gain. (Residual: I could not 100 % prove the key includes `msg.sender`; if the cap were global‑per‑pool this would be a cap‑bypass — flagged in the dependency map.) |
| **Repeated small swaps (repetition)** | Pool fees floor to 1 base unit on tiny trades (dust fee *avoidance*, not pool‑value extraction); oracle pricing has no contracting curve, so splitting does not compound output in the splitter's favour — each floored leg loses dust. Not disproportionate. |
| **Reserve‑skew → withdraw** | Redemption is oracle‑priced (by value), not reserve‑ratio; skewing reserves via swaps does not inflate a withdrawal. Also needs LP the attacker cannot obtain. |
| **Flash‑stake → `distributeRewards` → claim** | Staking requires holding pool LP (100 % already staked, protocol‑held); an outsider cannot acquire LP to stake, so the reward accounting is not attacker‑reachable. `distributeRewards` is role/condition‑gated. |
| **`rescueERC20` draining staked LP** | Reverts `InvalidToken()` even for the admin — the staking token is protected (`recovered/simulations/staking_drain_test.md`). |
| **Re‑initialise pool (`181f444e`) at a favourable ratio** | Reverts (bare `execution reverted`) for unprivileged **and** owner today because the `totalSupply==0` guard trips first (`totalSupply=2.09e18`). The decompiled body shows a `totalSupply==0` + not‑frozen gate and **no owner check**, but that cannot be empirically confirmed while supply>0 (the supply guard reverts before any auth check would surface). Driving `totalSupply` to 0 requires the protocol‑held staking contract to withdraw all LP, so it is not outsider‑reachable now. **Latent — verify the guard in real source (FINDINGS §latent‑1).** |
| **Missing guard on any config/privilege setter** | Every `set*`/`update*`/role/registrar/whitelist function reverts `OwnableUnauthorizedAccount` / `AccessControlUnauthorized` / `NotPoolRegistrar` / `Unauthorized` for an arbitrary caller (simulated across all 17 contracts, `ENTRYPOINTS.md`). No self‑grant path found. |
| **Payable fallback abuse** | Pool/router/staking revert on empty calldata; the oracle accepts ETH (for Pyth verification fees) but it is owner‑recoverable via `rescueETH`. No value trap. |

---

## Two latent items worth the team's attention (not exploitable today)

1. **`181f444e` re‑initialisation may not be owner‑restricted** — the decompiled body shows
   only a `totalSupply==0` + not‑frozen gate (no owner check), though this could not be
   confirmed empirically (supply>0 today). Benign while LP exists, but if the pool is ever
   emptied of LP, an arbitrary address could re‑bootstrap it against residual reserves.
   Confirm in real source; if correct, add an `onlyOwner`/factory guard.
2. **Per‑window swap cap appears per‑user** (SharedComponent session), hence
   Sybil‑bypassable. It therefore does **not** bound *aggregate* per‑window volume, so the
   only real bound on an oracle‑mispricing drain is the 50 % deviation cap + staleness +
   Pyth confidence (see B1/B2). If the cap is intended as a drain circuit‑breaker, it should
   be aggregate‑per‑pool, not per‑caller.

---

## What would change the verdict

If B1 (oracle verification) or B3 (swap/withdraw math) is defective in Ryze's real source,
there is a **direct, high‑severity, full‑reserve drain** — the no‑slippage design gives such
a bug maximal blast radius. The on‑chain guards are sound; the risk is concentrated exactly
in the two components I could not read. Prioritise obtaining verified source (or running a
forked‑state differential test with real Pyth Lazer fixtures) for `0x379d` (oracle) and the
pool's swap/withdraw path before relying on this deployment.
