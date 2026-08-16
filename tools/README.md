# Analysis harness (reproduction)

These are the scripts used to produce this bundle. They are the reproduction trail, not
part of the target system.

- `chain.py` — Base RPC + Etherscan V2 (`module=contract`) + Blockscout helpers
  (code, storage, calls, source, logs, token data). Base RPC: `https://mainnet.base.org`.
- `recover.py` — evmole selector/arg/mutability recovery + openchain signature resolution
  across the unverified contracts → `recovered/selectors/recovered_selectors.json`.
- `sim.py` — `eth_call` from arbitrary senders with revert decoding (Error/Panic/custom),
  used for the authority matrices in `recovered/simulations/`.

Decompilation was done with **heimdall-rs v0.9.2** (`heimdall decompile <addr> -r
https://mainnet.base.org --include-sol`); outputs are under `src/…decompiled.sol` (with
provenance headers) and `recovered/abi/`.

Keys used were the task‑provided Etherscan V2 and Blockscout keys. Note: Etherscan V2's
`getsourcecode` works for Base on the free tier, but `getcontractcreation` and the
`proxy` RPC actions are gated — creation/tx history came from Blockscout and direct RPC.

Nothing here needs to run for the bundle to be read; `recovered/bytecode/*.hex` is the
re‑analyzable ground truth.
