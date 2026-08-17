# Ryze Protocol — security audit

Audit of the target pool `0x40F3…` and its full trust graph (17 in‑scope contracts) on
Base, as configured at block ~50.07M (2026‑08‑17). Read alongside the source bundle in
`../src/`, recovered artifacts in `../recovered/`, and live state in `../state/`.

## Deliverables

1. **[FINDINGS.md](FINDINGS.md)** — the verdict, the trust model, the boundaries (what a
   clean on‑chain result does *not* cover), and every candidate examined with its kill
   reasoning. **Read this first.**
2. **[ENTRYPOINTS.md](ENTRYPOINTS.md)** — Artifact 1: the complete mechanical enumeration of
   all 467 external entry points across the 17 contracts (199 state‑changing), each with the
   guard that stopped an arbitrary caller, confirmed empirically by simulation.
3. **[STATE_DEPENDENCY_MAP.md](STATE_DEPENDENCY_MAP.md)** — Artifact 2: what each function
   writes, what reads it, and the compositions/sequences worked (skew→withdraw, repetition,
   price‑push→swap, resetSession, flash‑stake→claim, re‑init, self‑grant, intent replay,
   join↔withdraw round‑trip) with why each does or doesn't yield an exploit.

## Bottom line

No economic or unauthorized‑access exploit is demonstrable on the on‑chain surface that
could be recovered and simulated: every value‑moving and privilege‑granting entry point is
gated, verified caller‑by‑caller. The residual risk is concentrated in two things this audit
**could not verify from the chain** and that would be **full‑reserve‑drain severity** if
defective, because the oracle‑priced design has no reserve‑based slippage to bound a bad
price:

- **B1 — the price oracle's signature‑verification path** (`0x379d`, `0xb5db2d78`): not
  recoverable from bytecode.
- **B3 — the pool's swap/join/withdraw arithmetic**: not recoverable from bytecode.

Plus the inherited off‑chain trust in **Pyth Lazer and its trusted‑signer set** (B2), and
the total **owner centralization** (documented in `../state/authority_state.md`; excluded
from findings as a legitimate‑privilege matter, but the system's dominant trust assumption).

Obtain verified source (or run a forked‑state differential test with real Pyth Lazer signed
fixtures) for the oracle and the pool swap/withdraw path before relying on this deployment.

## Method & limits

Guards were confirmed by `eth_call` from an unprivileged sender against live state (not by
trusting the decompilation). The bespoke contracts are **unverified**; `../src/*.decompiled.sol`
is heimdall output and is unreliable for exact arithmetic and for cryptography‑heavy
functions — those are marked **[math‑boundary]** throughout and drive B1/B3. Anything that
depends on transaction ordering, other users' trades, or a privileged party using its own
powers was treated as out of scope per the engagement.
