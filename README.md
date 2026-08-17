# Ryze Protocol (Base) — Audit Source Bundle

**Target:** `0x40F3DAaE59BfE03f9Fb019Bb089Bb0C381DE27Cf` — *Ryze cbBTC‑USDC Pool*
(the discovery step labelled it "Factory, unverified"; it is in fact a **pool
instance**, and the factory is a separate contract — see below).

**Chain:** Base mainnet (chainid `8453`)
**Snapshot:** block `50053911`, 2026‑08‑16 (all live‑state figures are as of this block)
**Value at risk:** ≈ 195,967 USDC + 2.561 cbBTC held by the pool (~$452k), **100 % of pool LP is staked** in `0x5C6fBb85`.

> **Everything bespoke in this system is UNVERIFIED on Etherscan and Blockscout.**
> The source under `src/` for Ryze's own contracts is **recovered by decompilation**
> (heimdall‑rs) and cross‑checked against **on‑chain simulation** and **raw storage
> reads**. Only the external dependencies (Pyth Lazer, USDC, cbBTC, the owner's
> MetaMask 7702 wallet) are real verified source. Read `src/*/README` headers and
> `recovered/` before trusting any decompiled line literally.

---

## 1. What this system is

Ryze is a **bespoke, oracle‑priced, multi‑asset AMM**. Users do not swap against a
constant‑product curve; instead an **off‑chain Pyth Lazer** price feed provides the
exchange rate, a **router** executes user‑signed (EIP‑712) swap intents, and the
**pool** holds the reserves and mints/burns an LP ERC‑20. A **factory** deploys pools;
a family of **oracle‑manager / price‑store / registry** contracts hold weighting and
configuration; a **staking** contract holds the LP and distributes rewards.

The entire system — pool, factory, routers, oracle, price stores, registries,
libraries, staking — is **owned/administered by a single EOA `0x0A2C…3071C2`**, which
is itself an **EIP‑7702 smart account** delegated to MetaMask's stateless delegator.
There is no timelock, multisig, or on‑chain governance in the trust path. This
centralisation is the dominant fact of the deployment; see `state/authority_state.md`.

### Swap / value flow (how funds actually move)

```
 user signs EIP-712 swap intent  ─┐
                                  ▼
        MultiHopRouter (0x8e20…, "current authorized router")
          • verifies intent nonce/deadline
          • reads price from  PythLazerPriceOracle (0x379d…)  ── staticcall ──► Pyth Lazer proxy 0xacea761c ─► impl 0xbe065fb0 (VERIFIED)
          • checks pool is factory-registered (0xdf97…)                          (off-chain Pyth Lazer publishers sign prices; 4 trusted signers on 0x379d)
          • calls pool.swap  (selector 0x327d4ca5, router-gated)
                                  ▼
        RyzePool (0x40F3…, target)  — holds USDC + cbBTC reserves, is the LP ERC-20
          • delegatecalls PoolMathLib (0xa8d7…) for mint/burn/swap invariant math
          • reads weight/bound config from OracleManager (0xf3E9…) + price stores (0x4548…, 0x3960…)
          • moves reserve tokens (SafeERC20) to/from the caller/recipient
                                  ▼
        LP ERC-20 (the pool itself) ──► 100% staked in LPStaking (0x5C6fBb85…)
```

The pool's **public swap/mint/burn entrypoints revert `InvalidAuth()` for everyone
except an *authorized router***. Exactly one router is currently authorized
(`0x8e20…`). The owner may authorize/deauthorize routers at will (`setAuthorizedRouter`,
onlyOwner). See the empirical proof in `recovered/simulations/`.

---

## 2. Complete address inventory

Legend — **Verified?**: ✔ real source in `src/external/`; ✖ decompiled into `src/…` +
raw artifacts in `recovered/`. **Controller** is the address holding admin/owner power.

### Ryze contracts (all UNVERIFIED — decompiled)

| Address | Role | Size | In repo | Controller |
|---|---|---|---|---|
| `0x40F3DAaE…DE27Cf` | **Pool (TARGET)** — cbBTC‑USDC pool + LP ERC‑20 | 15,256 B | `src/target/RyzePool.decompiled.sol` | owner `0x0a2c` |
| `0x22f902cE…AF125` | Sibling pool (byte‑identical to target) | 15,256 B | same bytecode; see target | owner `0x0a2c` |
| `0xdf97B25A…612b49` | **PoolFactory** — `create()` entry, pool/quote‑token registry | 11,534 B | `src/factory/PoolFactory.decompiled.sol` | owner `0x0a2c` |
| `0xCa9a66Ab…713C3` | **PoolDeployer** — CREATE's pool instances | 19,148 B | `src/factory/PoolDeployer.decompiled.sol` | (called by factory) |
| `0x8e20A153…81DF70` | **MultiHopRouter (current, authorized)** — EIP‑712 intent swaps | 23,033 B | `src/routers/MultiHopRouter.current.decompiled.sol` | owner `0x0a2c` |
| `0xCA8A097f…14D77b` | MultiHopRouter (old, **deauthorized** 2026‑07‑22) | 23,649 B | `src/routers/MultiHopRouter.old.decompiled.sol` | owner `0x0a2c` |
| `0x379dDf0B…3479F2` | **PythLazerPriceOracle** — swap price source (`router.oracle()`) | 10,138 B | `src/oracle/PythLazerPriceOracle.decompiled.sol` | owner `0x0a2c` |
| `0xf3E9deFa…4E5b6A` | **OracleManager** (pool slot20) — AMM weight/bound config, AccessControl, `emergencyPaused` | 17,340 B | `src/oracle/OracleManager.pool.decompiled.sol` | DEFAULT_ADMIN `0x0a2c` |
| `0xae9fe22c…eD9757` | OracleManager (passed to `factory.create`; same family) | 17,399 B | `src/oracle/OracleManager.createArg.decompiled.sol` | DEFAULT_ADMIN `0x0a2c` |
| `0x4548b52a…683994` | **PriceStore / PoolRegistry** (pool slot22) — `registerPool`, delegatecalls `0x9d68…` | 7,981 B | `src/registry/PriceStore.slot22.decompiled.sol` | owner `0x0a2c` |
| `0x396050EE…54ED83` | PriceStore / PoolRegistry (pool slot23; same family) | 7,981 B | `src/registry/PriceStore.slot23.decompiled.sol` | owner `0x0a2c` |
| `0x3006c3D7…297D6e` | **SharedComponent** (pool slot21; factory `0xd613cc26`) — `authorizedPools`, refs `0xD4b5DD` | 6,983 B | `src/registry/SharedComponent.slot21.decompiled.sol` | owner `0x0a2c` |
| `0x552338ad…EF5621` | Registry (factory `0x20786fd0`) | 7,501 B | `src/registry/Registry.factory.decompiled.sol` | owner `0x0a2c` |
| `0x419469e6…639ED1` | Registry (early instance, later replaced) | 7,501 B | `src/registry/Registry.early.decompiled.sol` | owner `0x0a2c` |
| `0xa8d7fa8d…ae3919` | **PoolMathLib** — **DELEGATECALL** target of pool (runs in pool storage) | 3,442 B | `src/libraries/PoolMathLib.delegatecall.decompiled.sol` | hardcoded in pool bytecode |
| `0x9d687bb7…bec6247` | **PriceStoreLib** — DELEGATECALL target of PriceStore family | 4,478 B | `src/libraries/PriceStoreLib.delegatecall.decompiled.sol` | hardcoded in caller |
| `0xD4b5DD63…DD4100` | QuoterHelper — `getPoolInfo` + swap math, ref by SharedComponent | 13,695 B | `src/libraries/QuoterHelper.decompiled.sol` | — |
| `0x5C6fBb85…4F11252` | **LPStaking** — holds **100 % of pool LP**; stake/rewards; `rescueERC20`, `emergencyWithdraw` | 8,437 B | `src/staking/LPStaking.decompiled.sol` | DEFAULT_ADMIN+ADMIN `0x0a2c` |

### External dependencies (VERIFIED — real source)

| Address | Role | In repo |
|---|---|---|
| `0xacea761c…2df481` → impl `0xbE065fB0…438A64` | **Pyth Lazer** (off‑chain signed price verifier), EIP‑1967 proxy | `src/external/PythLazer/` |
| `0x833589fC…dA02913` → impl `0x2Ce6311d…9FD779` | **USDC** (Circle FiatTokenV2_2) — pool reserve | `src/external/USDC/` |
| `0xcbb7c000…ed33bf` → impl `0x7458bfDC…F5Aa72` | **cbBTC** (Coinbase FiatTokenV2_1) — pool reserve | `src/external/cbBTC/` |
| `0x63c0c19a…DAE32B` | **MetaMask EIP7702StatelessDeleGator** — owner EOA's smart‑account code | `src/external/EIP7702StatelessDeleGator/` |

### Privileged EOAs / recipients (no code, or role targets)

| Address | Role |
|---|---|
| `0x0A2C3a5b…3071C2` | **OWNER of everything.** EIP‑7702 account → delegate `0x63c0…` (MetaMask). Deployer of the pool. |
| `0x02210CF1…099790` | Pool `treasury()` — fee recipient (EOA) |
| `0xd7C006d0…3e86f3` | Pool `protocolAddress()` / factory `protocolAddress()` — protocol fee recipient (EOA) |
| `0x31D3a002…D1Cb7d` | Pool `distributionAddress()` — distribution recipient (EOA) |
| `0xbb0aB2b8…DffC83` | Router `feeCollector()` — router fee recipient (EOA) |
| `0xfe2BB86a…2A32c9`, `0xf813EF84…1f4F86f`, `0x0931A32d…152c1b43`, `0x408c0495…9f7174` | **4 trusted price signers** on the swap oracle `0x379d…` (see §4) |

---

## 3. Trust graph

### Downstream — what the target *leans on* (resolved by following stored/read/called addresses)

- **Reserve tokens:** USDC (`0x833589…`), cbBTC (`0xcbb7c0…`). Both are **upgradeable
  FiatToken proxies** controlled by Circle / Coinbase, with **blacklist & pause**. A
  freeze of the pool's balance, or a malicious impl upgrade, is a live downstream risk
  outside Ryze's control. (Reserve list confirmed from constructor args, `tokenIndex()`,
  and balances — not from the spam airdrop tokens also sitting in the pool; see
  `state/config_state.md`.)
- **PoolMathLib `0xa8d7fa8d`** — **delegatecalled** by the pool for mint/burn/swap math;
  runs in the pool's storage context (full access to reserves & LP accounting). Target
  is **hardcoded in the pool's bytecode** (not owner‑changeable).
- **OracleManager `0xf3E9…` (slot20)** and **PriceStores `0x4548…` (slot22) / `0x3960…`
  (slot23)** and **SharedComponent `0x3006…` (slot21)** — read by the pool for weights,
  bounds and pricing config. **These pointers ARE owner‑changeable** (`0x8b48b4de`,
  `0xa742ff2c`, `0xc692a51a`; all onlyOwner). PriceStore delegatecalls `0x9d68…`.
- **PoolFactory `0xdf97…`** — the pool reads it (`poolFactory()`); the router checks pool
  registration against it.
- **Swap oracle `0x379d…` → Pyth Lazer `0xacea761c` → off‑chain Pyth Lazer signers**
  (the actual price source; see §4).

### Upstream — what holds *power over* the target (resolved behaviourally + by simulation)

1. **Owner `0x0A2C…` (single EOA / MetaMask 7702 account).** Owns the pool, factory,
   both routers, the swap oracle, both oracle‑managers, all price stores/registries, and
   holds DEFAULT_ADMIN on the staking contract. It can (empirically confirmed — see
   `recovered/simulations/`): redirect `treasury`/`protocol`/`distribution` fee sinks,
   change fee/param values, **authorize an arbitrary new router** (which can then move
   reserves via swap), repoint the pricing components, freeze/flag LP accounts,
   change the swap oracle's Pyth config and **trusted signer set**. **This is the single
   most powerful position in the system.**
2. **Authorized router `0x8e20…`.** The only contract that can currently call the pool's
   value‑moving functions (swap/burn/mint revert `InvalidAuth` for anyone else). Its
   pricing comes from the oracle; a bug or malicious upgrade here directly moves reserves.
3. **Swap oracle `0x379d…` + its 4 trusted signers + Pyth Lazer.** Whatever price these
   produce is the rate at which reserves are exchanged. A compromised/misconfigured feed
   or signer set mis‑prices every swap. See §4 and UNRESOLVED.
4. **LPStaking `0x5C6fBb85`.** Custodies 100 % of the LP. Admin **cannot** `rescueERC20`
   the staked LP (protected — reverts `InvalidToken`; confirmed by simulation), but admin
   controls reward distribution and can rescue non‑LP tokens.
5. **Circle / Coinbase** (issuers of USDC / cbBTC) — can blacklist or freeze the pool's
   reserve balances.

---

## 4. Off‑chain trust: Pyth Lazer

Swap prices are **not stored on‑chain** (`getQuote` reverts `PriceOracle_InvalidAnswer`
as a plain view). Pricing is **pull‑based**: an off‑chain **Pyth Lazer** publisher
network signs price updates, the router submits the signed update with each swap, and the
`PythLazerPriceOracle (0x379d…)` verifies it against the **Pyth Lazer contract
`0xacea761c` (verified impl `0xbe065fb0`, "PythLazer")**, paying a `verification_fee`, and
against its own **trusted‑signer allowlist**.

- **Trusted signers (live):** `0xfe2BB86a…`, `0xf813EF84…`, `0x0931A32d…`, `0x408c0495…`
  (all `isTrustedSigner == true`). Set by the owner on 2026‑04‑12/13.
- **Feed configuration (live `feedConfigs`):** USDC → Pyth Lazer feed **id 7**, cbBTC →
  feed **id 397**, WETH → feed **id 631** (each with heartbeat `3000`, deviation `100`,
  scale `1e18`, correct decimals). See `state/config_state.md`.

**What the chain cannot tell you (residuals for the audit):** whether feed ids 7 / 397 /
631 truly map to USDC/USD, cbBTC/USD, WETH/USD in Pyth Lazer's registry; whether the 4
trusted signers are genuine Pyth Lazer keys or owner‑controlled keys; and the exact
staleness/confidence enforcement inside the signed‑update verification path. These are in
`UNRESOLVED.md`.

---

## 5. Repo layout

```
src/
  target/        RyzePool (0x40F3, target) — decompiled
  factory/       PoolFactory (0xdf97), PoolDeployer (0xCa9a)
  routers/       MultiHopRouter current (0x8e20) + old (0xCA8A)
  oracle/        PythLazerPriceOracle (0x379d), OracleManager x2 (0xf3E9, 0xae9f)
  registry/      PriceStore x2 (0x4548, 0x3960), Registry x2 (0x5523, 0x4194), SharedComponent (0x3006)
  libraries/     PoolMathLib (0xa8d7, delegatecall), PriceStoreLib (0x9d68, delegatecall), QuoterHelper (0xD4b5)
  staking/       LPStaking (0x5C6fBb85)
  external/      VERIFIED real source: PythLazer, USDC, cbBTC, EIP7702StatelessDeleGator
recovered/
  abi/           heimdall + evmole ABIs per contract
  bytecode/      raw runtime bytecode (.hex) per contract — re-analyzable ground truth
  selectors/     evmole selector + arg-type + mutability recovery
  simulations/   empirical eth_call authority matrices (pool, staking)
  guard_analysis.md   per-function guard / access-control write-up
state/
  live_state.json          machine-readable snapshot
  authority_state.md       who holds power right now
  config_state.md          live parameter / feed / flag values (+ inconsistencies flagged)
integrity/
  integrity_checks.md      shared building blocks vs known-good upstream
tools/                     analysis scripts used to produce this bundle (chain.py, sim.py, recover.py)
UNRESOLVED.md              everything that remains genuinely open
```

**Start with** `state/authority_state.md` (power) and `recovered/guard_analysis.md`
(per‑function reachability), then read the decompiled `src/` with the caveats in each
file header, using `recovered/bytecode/` as the ground truth for any re‑analysis.
