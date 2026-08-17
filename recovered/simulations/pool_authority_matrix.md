# Pool `0x40F3` — empirical authority matrix

Method: `eth_call` against current chain state (block 50053911) with `from` set to an
**unprivileged** address (`0x1111…1111`) and to the **owner** (`0x0A2C…3071C2`). This
executes the function body and surfaces the revert reason without committing state. Args
are best‑effort; the purpose is to classify the **guard**, not to complete a valid
operation. Raw results: `pool_sim_matrix.json`.

| Function (selector) | from UNPRIVILEGED | from OWNER | Classification |
|---|---|---|---|
| `updateAddresses` (`0x334c1439`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| `updateFees` (`0x6db79437`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| `setParams` (`0x0ada9e86`) | `OwnableUnauthorizedAccount` | (bounds‑revert w/ dummy args) | onlyOwner |
| `setAuthorizedRouter` (`0x1b76262a`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| `setAuthorizedRouter` (`0xb387cb65`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| set OracleManager ptr (`0x8b48b4de`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| set PriceStore ptr (`0xa742ff2c`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| set SharedComponent ptr (`0xc692a51a`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| bool setter (`0x9520657f`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| cap setter (`0xcbffa754`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| `transferOwnership` (`0xf2fde38b`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| `renounceOwnership` (`0x715018a6`) | `OwnableUnauthorizedAccount` | **OK** | onlyOwner |
| **swap** (`0x327d4ca5`) | `InvalidAuth` | `InvalidAuth` | **router‑gated** (owner is not a router) |
| `0x25454dc7` | `InvalidAuth` | `InvalidAuth` | router‑gated |
| `0xa8619732` | `InvalidAuth` | `InvalidAuth` | router‑gated |
| `burnLPTokens` (`0x0a0a4189`) | `InvalidAuth` | `InvalidAuth` | router‑gated (see caveat in guard_analysis) |
| `initialize` (`0xcba0ae93`) | (rate‑limited RPC) | `InvalidConfig` | already initialized |

**Reading:** two disjoint privilege classes. The **owner** controls *configuration and
router authorization* but cannot itself move funds; an **authorized router** controls
*value movement* but nothing else. The owner can collapse this separation at any time by
authorizing a router it controls. There is no third party in the pool's own access
control — no timelock, no multisig.
