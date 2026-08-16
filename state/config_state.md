# Live configuration state (snapshot block 50053911, 2026‑08‑16)

Values read directly from chain. WAD = 1e18 = "1.0". Where a field's *meaning* is
inferred from decompilation it is marked **(inferred)** — confirm against
`src/…decompiled.sol` + `recovered/`.

## Pool `0x40F3` — reserves & LP

| Item | Value |
|---|---|
| Reserve asset 0 | USDC `0x833589…` (index 1 in `tokenIndex`, decimals 6) |
| Reserve asset 1 | cbBTC `0xcbb7c0…` (index 2 in `tokenIndex`, decimals 8) |
| Reserve balance | 195,967.089313 USDC + 2.56115255 cbBTC (~$452k) |
| `getAssetsLength()` | 2 |
| LP `name` / `symbol` / `decimals` | "Ryze cbBTC-USDC Pool" / "cbBTC-USDC" / 18 |
| LP `totalSupply` | 2.0900252261416434 (all staked in `0x5C6fBb85`) |

> The pool address also holds ~37 unrelated **spam/airdrop tokens** (Robinhood, "SPACEX
> IPO", assorted meme coins — see `recovered/` notes). These are **not** designated
> reserves: `tokenIndex()` only recognises USDC and cbBTC, and the constructor set the
> asset list to `[USDC, cbBTC]`. They are dust sent to the address and do not count toward TVL.

## Pool `0x40F3` — parameters (raw storage; **inferred** labels)

| Slot | Raw | WAD | Inferred meaning |
|---|---|---|---|
| 12 / 13 | 1e18 / 1e18 | 1.0 / 1.0 | per‑asset scaling / normalization factor **(inferred)** |
| 15 / 16 | 5e17 / 5e17 | 0.5 / 0.5 | **per‑asset target weights (50/50)** **(inferred)** |
| 17 / 18 | 2.5e17 / 2.5e17 | 0.25 / 0.25 | per‑asset weight/deviation bound **(inferred)** |
| 24 / 25 | 5e13 / 5e13 | 0.005% | fee component(s) (set by `setParams` `0x0ada9e86`) **(inferred)** |
| 26 | 1 | — | mode/active flag **(inferred)** |
| 27 | 5e16 | 5% | fee/deviation cap **(inferred)** |
| 28 | 1.5e17 | 15% | max deviation / slippage bound **(inferred)** |
| 29 / 30 | 5e13 / 5e13 | 0.005% | fee split component(s) **(inferred)** |
| 35 | 5e24 | 5,000,000 × 1e18 | supply/notional cap, set via `0xcbffa754` **(inferred)** |

`params()` (`0xcff0ab96`) returns slots 24–30 as a struct:
`[5e13, 5e13, 1, 5e16, 1.5e17, 5e13, 5e13]`. `setParams` (`0x0ada9e86`, onlyOwner) enforces
an upper bound of `0x02c68af0bb140000` = **0.2 (20%)** on its first argument.
`updateFees(uint,uint)` has recently been set to `2e14` (0.02%) and to `0`.

> **Flag — fee semantics uncertain.** Which slot is the *swap* fee vs the *protocol* /
> *treasury* / *distribution* split cannot be pinned unambiguously from decompilation
> (heimdall merges these mappings). The pool has three fee sinks — `treasury`
> `0x02210CF1`, `protocolAddress` `0xd7C006d0`, `distributionAddress` `0x31D3a0` — all
> owner‑settable via `updateAddresses`. The audit should map each fee field to its sink
> from the recovered source before reasoning about fee‑theft paths.

## Pool `0x40F3` — component pointers (all owner‑settable)

| Slot | Address | Role | Setter (onlyOwner) |
|---|---|---|---|
| 6 | `0x0a2c…` | owner | `transferOwnership` |
| 7 | `0xdf97…` | poolFactory | (constructor) |
| 8 | `0x02210CF1…` | treasury | `updateAddresses` |
| 9 | `0xd7C006d0…` | protocolAddress | `updateAddresses` |
| 10 | `0x31D3a0…` | distributionAddress | `updateAddresses` |
| 20 | `0xf3E9deFa…` | OracleManager (weights/bounds) | `0x8b48b4de` |
| 21 | `0x3006c3D7…` | SharedComponent | `0xc692a51a` |
| 22 | `0x4548b52a…` | PriceStore | `0xa742ff2c` |
| 23 | `0x396050EE…` (+ ts field) | PriceStore #2 | `0xa742ff2c` |

> **Note on the slot‑23 timestamp.** Slot 23 packs the address `0x396050EE…` with a
> 4‑byte field `0x6a2952bb = 1781093051` (2026‑06‑10, **~67 days before snapshot**). This
> matches the block when `0xa742ff2c(0x396050EE)` was called — i.e. it is a
> **"component‑set‑at" marker, not a live price timestamp**. Because swap pricing is
> pull‑based (Pyth Lazer data supplied per‑transaction), this stale‑looking value is
> **not** evidence of a stale price feed. Confirm the field's use in the decompiled source.

## Factory `0xdf97`

| Item | Value |
|---|---|
| `owner` | `0x0a2c` |
| `poolCreator` | `0xCa9a…` |
| `protocolAddress` | `0xd7C006d0…` |
| `getQuoteTokens()` | `[USDC]` (only USDC whitelisted as a quote token) |
| `getAllPools()` | `[0x22f902cE…, 0x40F3…]` (2 pools; `getPoolCount()=2`) |
| `WAD()` | 1e18 |

## Swap oracle `0x379d` — Pyth Lazer feed config

| Asset | `feedConfigs` (feedId, heartbeat, deviation, scale, decimals, active) |
|---|---|
| USDC `0x833589…` | (**7**, 3000, 100, 1e18, 6, 1) |
| cbBTC `0xcbb7c0…` | (**397**, 3000, 100, 1e18, 8, 1) |
| WETH `0x4200…0006` | (**631**, 3000, 100, 1e18, 18, 1) — configured but not used by the target pool |
| `pythLazer()` | `0xacea761c…` (impl `0xbe065fb0`, verified "PythLazer") |
| trusted signers | `0xfe2BB86a…`, `0xf813EF84…`, `0x0931A32d…`, `0x408c0495…` (all active) |

> **Flag — feed‑id correctness (unverifiable on‑chain).** The mapping USDC→7, cbBTC→397,
> WETH→631 must be checked against Pyth Lazer's official feed registry. A wrong feed id
> (e.g. a feed whose price is not the asset's USD price) would mis‑price every swap while
> looking perfectly configured on‑chain. See `UNRESOLVED.md`.
