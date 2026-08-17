# Artifact 2 — State‑dependency map & composition analysis

For each piece of trusted state: **what writes it**, **what reads it**, and the
**compositions/sequences examined** (including repetition and boundary cases) with why each
does not yield an exploit. Reachability tags (`OWNER` / `ROUTER` / `AUTH‑POOL` / `ROLE` /
`OPEN` = arbitrary caller) come from the empirical sweep in `ENTRYPOINTS.md`. Where the
composition's safety depends on arithmetic that heimdall could not recover, it is marked
**[math‑boundary]** and cross‑referenced to `FINDINGS.md` B1–B4.

Reachability of the actors that matter:
- **Swap** = pool `327d4ca5`/… : callable **only by the authorized router** (`InvalidAuth`
  for everyone else). Users reach it **through** `MultiHopRouter 0x8e20`, whose swap
  functions are OPEN to any EOA for a whitelisted pool (three third‑party EOAs use them live).
- **Withdraw** (`7a0bcd2b`) : OPEN, but requires the caller to hold pool LP.
- **Owner/role/registrar/whitelist setters** : never OPEN (verified).

---

## S1 — Pool reserves (ERC‑20 balances of USDC + cbBTC held by `0x40F3`)

- **Writers:** router‑mediated swap (`327d4ca5` etc., ROUTER); withdraw `7a0bcd2b` (OPEN, LP‑gated); initial mint `181f444e` (OPEN, `totalSupply==0`‑gated); fee transfers to treasury/protocol/distribution.
- **Readers:** withdrawal amount computation; swap output computation; quote functions (`a5bde596`/`6700022e`, pure).
- **Compositions examined:**
  - *swap‑to‑skew reserves → withdraw more* — withdrawal is **oracle‑priced by value**, not by reserve ratio, so skewing the USDC/cbBTC mix does not increase a redemption. Also needs LP. **No gain.**
  - *large vs many swaps (repetition)* — no constant‑product curve ⇒ price does not move with trade size; splitting cannot compound output. Pool fees floor to dust on small legs (fee avoidance, not extraction). **No disproportionate gain.** **[math‑boundary]** on exact rounding direction of swap output.
  - *drain reserves via a single huge swap* — bounded only by the oracle price + 50 % deviation cap + session limits, **not** by reserves; safe **iff** the oracle price is honest (B1/B2).

## S2 — LP token supply & balances (`totalSupply`, `storage_map_a[account]`)

- **Writers:** mint `181f444e` (OPEN, `totalSupply==0`); withdraw/burn `7a0bcd2b`/`burnLPTokens` (burn caller's LP; burn is ROUTER‑gated); `transfer`/`transferFrom` (OPEN, standard ERC‑20); router‑flag setters `1b76262a`/`b387cb65` (OWNER — write the top‑byte auth flag in the same slot).
- **Readers:** withdrawal pro‑rata; `isAuthorizedRouter` (reads the top‑byte flag of the *same* mapping); ERC‑20 transfers.
- **Compositions examined:**
  - *forge router authorization via LP‑balance overflow into the flag byte* — the auth flag lives in the top byte (bits 248‑255) of the balance word; the balance occupies the low 248 bits. Reaching bit 248 needs a balance ≥ 2^248 (~4.5e74), impossible against a 2.09e18 supply. **Not reachable.**
  - *mint → withdraw round‑trip* — `181f444e` is `totalSupply==0`‑gated and currently blocked; not an outsider path today. **Latent** (FINDINGS §latent‑1).
  - *acquire LP to reach withdraw* — outsiders cannot mint (gated) and 100 % of LP is staked/protocol‑held; the only outsider route to LP is a router‑mediated join, whose valuation vs withdraw is **[math‑boundary]** (FINDINGS B3).

## S3 — Oracle price (Pyth Lazer data consumed by `PythLazerPriceOracle 0x379d`)

- **Writers:** `0xb5db2d78` price ingestion (OPEN, but requires signed Pyth Lazer data + pays `verification_fee`); feed/signeretup (`fdf2ed1e`, `edb1e47a`, `e224aa00`, `bacf9946` — all OWNER).
- **Readers:** router swap pricing → pool swap.
- **Compositions examined:**
  - *push a favourable price → swap at it* — the write path requires data that passes Pyth Lazer verification; forging it needs a valid trusted‑signer signature. **Safe iff verification is real — UNVERIFIABLE from bytecode (FINDINGS B1).** This is the crux of the whole system.
  - *stale cached price → swap* — a ~60 s staleness bound (`0xea60`=60000 ms vs `block.timestamp*1000`) was observed; reads outside the window revert `PriceOracle_InvalidAnswer`. Bounds staleness **if** applied on the read path (partially observed).
  - *feed‑id confusion* (USDC→7, cbBTC→397, WETH→631) — correctness of these ids vs Pyth Lazer's registry is **off‑chain‑unverifiable** (B2); a wrong id mis‑prices while looking configured.

## S4 — Session accumulator & pool limits (`SharedComponent 0x3006`)

- **Writers:** `096db53b` / `78d72daa` session update (AUTH‑POOL — only an authorized pool, i.e. the pool itself during a swap); **`resetSession` (OPEN)**; `setPoolConfig 80d433f5`, flag setters `50bc2e96`/`30ad9a88`, `d3c907a6` (all OWNER).
- **Readers:** the pool's swap path (per‑window volume/deviation check).
- **Live config (`poolConfigs(0x40F3)`):** windows 300 s & 86400 s, cap param ~0.899e18, deviation 0.5e18 (50 %), reference token USDC, enabled.
- **Compositions examined:**
  - *`resetSession` to bypass a per‑window swap cap* — `getSession(pool,user)` is keyed by **(pool, user)**, so the accumulator and its reset are per‑caller. Per‑user caps are **Sybil‑bypassable** anyway (use N addresses), so `resetSession` grants nothing beyond Sybil. **No disproportionate gain.** *Residual:* I could not fully prove the key includes `msg.sender`; **if** the accumulator were global‑per‑pool, OPEN `resetSession` would be a genuine circuit‑breaker bypass — flagged for source confirmation.
  - *consequence for S1 drain‑bound* — because the cap is per‑user/Sybil‑bypassable, it does **not** bound aggregate per‑window volume; the effective bound on an oracle‑mispricing drain is the 50 % deviation cap + staleness + Pyth confidence only (FINDINGS §latent‑2).

## S5 — Staking stakes & reward accounting (`LPStaking 0x5C6fBb85`)

- **Writers:** `stake`/`stakeAll`/`stakeFor`/`unstake`/`emergencyWithdraw` (OPEN, operate on caller's own LP; require holding LP); `distributeRewards` (ROLE/condition‑gated); `400d18c5` (ROUTER — swap‑time accounting hook); reward‑token admin (ROLE).
- **Readers:** `claimRewards`, `getPendingRewards`, `getEligibleBalance`.
- **Compositions examined:**
  - *flash‑stake just before `distributeRewards`, claim, unstake* — requires acquiring pool LP first, which an outsider cannot (S2). The reward system is **not attacker‑reachable** without a pre‑existing LP position. **No gain.**
  - *`rescueERC20` the staked LP* — reverts `InvalidToken()`; staked token protected (simulated).
  - *`emergencyWithdraw` / `unstake` more than staked* — gated by the caller's own recorded stake (`InsufficientStaked`/`InvalidAmount`). Operates on own funds.

## S6 — Router configuration (`MultiHopRouter 0x8e20`)

- **Writers:** `setOracle`, `setFeeCollector`, `setIntentFee`, `setMaxHops`, whitelist `c8e3860b`, pause `cc2a8874`/`bfdad62e` — **all OWNER** (verified).
- **Readers:** every swap (reads `oracle`, `feeCollector`, whitelist, `maxHops`, intent nonces).
- **Compositions examined:**
  - *self‑whitelist then swap an un‑registered pool* — whitelist setter is OWNER‑only; no self‑grant. **Not reachable.**
  - *point `oracle` at a malicious price source* — OWNER‑only (centralization, excluded).
  - *intent replay / nonce reuse* — nonce & domain logic **[math‑boundary]** (FINDINGS B4); self‑referential swaps limit upside.

## S7 — Oracle trusted signers & feed configs (`0x379d`)

- **Writers:** `setTrustedSigner bacf9946`, feed setters `fdf2ed1e`/`edb1e47a`/`e224aa00` — **all OWNER**.
- **Readers:** the price‑verification path (S3).
- **Composition:** *add a malicious signer / repoint a feed* — OWNER‑only (centralization, excluded); but note B2 — if the *existing* trusted signers are owner‑controlled, prices are already owner‑signed.

## S8 — Factory / registry / oracle‑manager config (`0xdf97`, `0x5523`, `0x3960`, `0x4548`, `0xf3E9`, `0xae9f`)

- **Writers:** pool/quote‑token/creator/registrar management, weight/bound params, `emergencyPause` — **all OWNER or ROLE or AUTH‑POOL** (verified `ENTRYPOINTS.md`).
- **Readers:** pool creation; swap weight/bound checks; pool registration gating.
- **Compositions examined:** *register a rogue pool / add a rogue quote token / grant self a role / unpause* — every writer rejects an arbitrary caller (`OwnableUnauthorized` / `NotPoolRegistrar` / `AccessControlUnauthorized` / `Unauthorized`). Pool registration requires `poolRegistrar` or owner. **No self‑grant or rogue‑registration path.**

---

## Delegatecall libraries (`PoolMathLib 0xa8d7`, `PriceStoreLib 0x9d68`)

- **Direct calls** to these libs execute against the **library's own (empty) storage**, not
  the pool's/price‑store's — so directly invoking `1ebe5ba8`/`9b00081e`/`719d393a` (reachable,
  revert on empty state or return constants) **cannot touch pool funds**. The libraries only
  matter when `delegatecall`ed by the pool/price‑store, where the target is **hardcoded in
  bytecode** (not owner‑changeable), removing a swap‑in‑malicious‑lib vector. Their internal
  math is **[math‑boundary]** (part of S1/S3).

---

## Summary of compositions worked

| Sequence | Reachable by outsider? | Result |
|---|---|---|
| swap‑skew → withdraw | needs LP | oracle‑priced redemption neutralises skew — no gain |
| many small swaps vs one (repetition) | yes (via router) | no curve to compound; fees floor to dust — no gain [math‑boundary on rounding] |
| push price (`b5db2d78`) → swap | yes, but needs valid Pyth sig | **safety = B1 (unverifiable)** |
| stale price → swap | yes | ~60 s bound observed |
| `resetSession` → swap again | yes | per‑user/Sybil‑equivalent — no gain |
| flash‑stake → distribute → claim | **no** (needs LP) | not reachable |
| mint `181f444e` at fresh ratio | no (totalSupply>0) | latent if pool emptied |
| self‑whitelist / self‑role / rogue pool | **no** | all setters OWNER/registrar‑gated |
| overflow LP balance into router‑auth flag | no | needs 2^248 balance |
| intent replay | yes | limited upside [math‑boundary B4] |
| join → withdraw round‑trip | yes (router join) | **valuation consistency = B3 (unverifiable)** |
