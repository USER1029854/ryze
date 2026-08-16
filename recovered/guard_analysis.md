# Recovered behaviour & guard analysis

Method: function selectors + argument types + mutability recovered with **evmole**;
control‑flow/guards from **heimdall** decompilation; access control **empirically
confirmed** by `eth_call` from an unprivileged address vs the owner/admin against current
chain state (`recovered/simulations/`). Custom‑error selectors resolved via openchain /
by matching OZ v5 signatures.

Error → meaning: `0x118cdaa7 OwnableUnauthorizedAccount`, `0x60907fd1 InvalidAuth`,
`0x2c5211c6 InvalidAmount`, `0xc1ab6dc1 InvalidToken`, `0x3ee5aeb5
ReentrancyGuardReentrantCall`, `0xe450d38c ERC20InsufficientBalance`, `0x5274afe7
SafeERC20FailedOperation`, `0xe2517d3f AccessControlUnauthorizedAccount`.

## Pool `0x40F3` — function classes

**ERC‑20 (LP token) — open, standard:** `transfer`, `transferFrom`, `approve`,
`balanceOf`, `allowance`, `totalSupply`, `name`, `symbol`, `decimals`.

**onlyOwner (revert `OwnableUnauthorizedAccount` from non‑owner, OK from `0x0a2c`) — confirmed by simulation:**

| Selector | Name / purpose (inferred) |
|---|---|
| `0x334c1439` | `updateAddresses(treasury, protocol, distribution)` — redirect fee sinks |
| `0x6db79437` | `updateFees(uint,uint)` |
| `0x0ada9e86` | `setParams(...)` — fee/weight params, ≤20% cap on arg0 |
| `0xcbffa754` | set cap param (slot 35) |
| `0x1b76262a`, `0xb387cb65` | `setAuthorizedRouter(address, flag)` — write router‑auth flag |
| `0x8b48b4de` | set OracleManager pointer (slot 20) |
| `0xa742ff2c` | set PriceStore pointer (slot 22/23) |
| `0xc692a51a` | set SharedComponent pointer (slot 21) |
| `0x9520657f` | onlyOwner bool setter (pause/flag — inferred) |
| `0xf2fde38b` | `transferOwnership` |
| `0x715018a6` | `renounceOwnership` (would brick admin) |

**Router‑gated (revert `InvalidAuth` for BOTH unprivileged AND owner — reachable only by an authorized router) — confirmed by simulation:**

| Selector | Purpose (inferred) |
|---|---|
| `0x327d4ca5` | **swap** (`address,uint,uint,address,(uint,uint)[],address`) — the public swap entry |
| `0x25454dc7` | `(address,address,uint)` — token move / swap helper |
| `0xa8619732` | `(address,bool,uint)` |
| `0x0a0a4189` | `burnLPTokens(uint)` |

> The owner is **not** an authorized router, so it cannot itself call swap/burn; it must
> first authorize a router (which it can do unilaterally). The single currently‑authorized
> router is `0x8e20…`.

**Reentrancy‑guarded value movers (delegatecall to PoolMathLib `0xa8d7fa8d`):**
- `0x7a0bcd2b(uint,uint,address)` — **withdraw**: burns caller LP, delegatecalls
  `0x1ebe5ba8` (compute out), transfers a reserve token out via SafeERC20 to the caller‑
  supplied recipient. Uses reentrancy lock (`store_c`).
- `0x181f444e(uint,uint,address,uint)` — **initial mint**: guarded `require(totalSupply==0)`;
  delegatecalls `0x9b00081e`. (Owner used this once at 2026‑04‑12 to bootstrap liquidity.)

> **Note (decompiler vs simulation).** heimdall renders the pool's several distinct
> mappings as one `storage_map_a`; e.g. `balanceOf`, `tokenIndex` and the router‑auth flag
> all appear to read `storage_map_a`. Treat mapping identities as unreliable and defer to
> the simulation results. `burnLPTokens` reverts `InvalidAuth` in simulation from both
> owner and a random caller — i.e. it is auth‑gated in practice even though the decompiled
> body shows balance/flag checks; the precise predicate is unconfirmed.

## MultiHopRouter `0x8e20` (current)

EIP‑712 signed‑intent router. Getters: `oracle()=0x379d`, `factory()=0xdf97`,
`feeCollector()=0xbb0aB2b8`, `owner()=0x0a2c`, `maxHops()=5`, `eip712Domain()`,
`swapNonces(address)`, `joinNonces(address)`. onlyOwner setters: `setOracle`,
`setFeeCollector`, `setIntentFee`, `setMaxHops`, `transferOwnership`. Errors observed:
`DeadlineExceeded`, `InvalidNonce`, `NotWhitelisted`, `PoolNotRegistered`, `InvalidPath`,
`MaxBatchSizeExceeded`, `InvalidAuth`. It reads price from `oracle().<0x9efd6f72>` via
staticcall and validates pools against the factory (`0x9a93917c`). Embedded name string
"MultiHopRouter". A `NotWhitelisted` path implies a caller/relayer allowlist inside the
intent flow — see UNRESOLVED (relayer/solver identity).

## PythLazerPriceOracle `0x379d`

Getters: `pythLazer()`, `isTrustedSigner(address)`, `feedConfigs(address)`,
`getQuote(uint,address)`, `getAssetDecimals(address)`, `owner()`. onlyOwner setters
(`setTrustedSigner 0xbacf9946`, feed setters `0xedb1e47a`/`0xfdf2ed1e`, `rescueERC20`,
`rescueETH`). `getQuote` as a pure view reverts `PriceOracle_InvalidAnswer` — prices are
**pull‑based** (signed Lazer update supplied per‑call), verified against Pyth Lazer
`0xacea761c` (`verification_fee`) and the trusted‑signer set.

## OracleManager `0xf3E9` / `0xae9f`

OpenZeppelin `AccessControl` (`grantRole`/`revokeRole`/`hasRole`/`getRoleAdmin`/
`DEFAULT_ADMIN_ROLE`/`supportsInterface`). Has an **`emergencyPaused`** flag gating
functions, and ~8 `keccak256(role)` constants compared in‑code (role‑gated price/param
paths). Holds the WAD weight/bound constants (identical config values in both instances).
`0x0a2c` holds `DEFAULT_ADMIN_ROLE` on both. No `ecrecover` — this contract does not
verify signatures itself; pricing signatures live in the router/oracle path (Pyth Lazer).

## PriceStore family `0x4548` / `0x3960` (and registries `0x5523`/`0x4194`, shared `0x3006`)

`registerPool`/`deregisterPool`/`authorizedPools(address)`/`poolRegistrar()`/`owner()`.
Pool registration gated to `poolRegistrar` or `owner` (error `0x949b30c2`). **PriceStore
delegatecalls `0x9d687bb7`** (library `0x719d393a`) — runs in the store's storage context.

## LPStaking `0x5C6fBb85`

`AccessControl` (`DEFAULT_ADMIN_ROLE`, `ADMIN_ROLE`, `REWARD_DISTRIBUTOR_ROLE`).
User: `stake`/`stakeAll`/`stakeFor`/`unstake`/`claimRewards`/`emergencyWithdraw`.
Admin: `distributeRewards`, `whitelistRewardToken`, `removeRewardToken`, `setRouter`,
`rescueERC20`, `rescueETH`. A router‑only path (`require(msg.sender==router)`, error
`0x6fdfe141`) lets the router update staking accounting on swaps. **Staked LP is protected
from `rescueERC20`** (reverts `InvalidToken`); see `recovered/simulations/staking_drain_test.md`.

## PoolFactory `0xdf97`

`Ownable2Step`. `create(bytes,bytes,address,(address,uint)[],uint)` (`0x70f2f216`),
`addPoolCreator`/`removePoolCreator`/`isPoolCreator`, `addQuoteToken`/`removeQuoteToken`/
`getQuoteTokens`, `isPool`/`pools`/`getAllPools`/`getPoolCount`, `poolCreator()`,
`protocolAddress()`. Emits a `PoolCreated`‑style event wiring pool → oracle‑manager →
protocol/treasury at creation (decoded in the creation‑tx analysis).
