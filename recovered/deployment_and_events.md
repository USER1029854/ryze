# Deployment & creation‑event evidence

Primary on‑chain evidence for how the target pool was wired at birth. Source: creation
transaction `0xc3fd9b8052f67ef9ec6e99a6b6c824947306b27dcb69e45aa51a92d4d0faecde`.

## Deployment chain

```
EOA 0x0a2c (owner, EIP-7702 acct)  ──create()──►  PoolFactory 0xdf97
   factory.create(name,symbol,oracleMgr,tokens[],feeArg)  selector 0x70f2f216
       ├─ internally: PoolDeployer 0xCa9a  CREATE's the pool  (Blockscout "creator")
       └─ pool 0x40F3 deployed & wired
```

Decoded `create()` calldata:
- name = "Ryze cbBTC-USDC Pool", symbol = "cbBTC-USDC"
- oracle‑manager arg = `0xae9fe22c…` (an OracleManager instance)
- tokens[] = `[(USDC, 0), (cbBTC, 0)]`
- fee/param arg = `0xe35fa931a000` = 250,000,000,000,000 (2.5e14)

## Creation‑log events (6 logs)

| # | Emitter | Event (topic0) | Decoded |
|---|---|---|---|
| 0 | pool `0x40F3` | `OwnershipTransferred(0x0,0x0a2c)` | **pool owner set to `0x0a2c`** |
| 1 | pool `0x40F3` | custom `0x1a5f813f…` | references `0x552338…` (a registry) |
| 2 | `0x552338` | custom `0x26f4b31b…` | registry logs (pool `0x40F3`, factory `0xdf97`) |
| 3 | factory `0xdf97` | `PoolCreated`‑style `0x013884e7…` | pool `0x40F3`, oracleMgr `0xae9fe22c`, `0x02210CF1` (treasury), data: `0xd7C006d0` (protocol) + name/symbol |
| 4 | factory `0xdf97` | `0x3373250f…` | pool `0x40F3`, `0x02210CF1`, `1` |
| 5 | factory `0xdf97` | `0x5b805097…` | pool `0x40F3`, `0x31D3a0` (distribution), `1` |

This is the origin of the treasury / protocol / distribution wiring later confirmed live
via `treasury()` / `protocolAddress()` / `distributionAddress()`.

## Owner admin history on the pool (selected, from tx history)

| Date | Call | Effect |
|---|---|---|
| 2026‑04‑12 | `181f444e` initial mint | bootstrap liquidity (only time `totalSupply==0` path usable) |
| 2026‑04‑12 | `setAuthorizedRouter(0xCA8A097f, 1)` | authorize first router |
| 2026‑04‑12 | `cbffa754(5e24)` | set cap param (slot 35) |
| 2026‑04‑14 | `approve(0x5C6fBb85, MAX)` | MAX LP allowance to staking contract |
| 2026‑06‑03 → 06‑10 | `a742ff2c(…)`, `8b48b4de(0xf3E9…)` | set/replace pricing component pointers (slots 20/22/23) |
| 2026‑06 / 07 | `updateFees`, `0x0ada9e86` setParams | fee/param retuning |
| 2026‑07‑22 | `setAuthorizedRouter(0xCA8A097f, 0)` then `(0x8e20A153, 1)` | **rotate router: deauthorize old, authorize current** |

Swap‑oracle (`0x379d`) admin history: `setTrustedSigner ×4` (2026‑04‑12/13) and feed
configuration for cbBTC/USDC/WETH (2026‑04‑12). See `state/config_state.md`.
