# Integrity checks — building blocks vs known‑good

## 1. Bytecode identity classes (structural integrity)

Computed as `keccak256(runtime bytecode)` over all reached contracts. This establishes
which contracts are genuinely the same code (so a finding on one applies to its twin) and
which are unique.

| Class | Members | Size | Meaning |
|---|---|---|---|
| identical | Pool `0x40F3` **=** sibling pool `0x22f902cE` | 15,256 B | The two deployed pools are **byte‑identical**. One review covers both. |
| same family, diff code | OracleManager `0xf3E9` vs `0xae9f` | 17,340 / 17,399 B | Same storage layout & config constants, **different bytecode** (recompile / different immutables). Worth a source‑level diff. |
| same family, diff immutables | PriceStore `0x4548` vs `0x3960` | 7,981 B each | Equal size, different hash → same source, different constructor immutables. |
| unique | factory, creator, both routers, swap oracle, both registries, shared, all 3 libraries, staking, quoter | — | one‑of‑a‑kind bespoke contracts |

Full hashes are derivable from `recovered/bytecode/*.hex`.

## 2. External dependencies — verification & proxy consistency

All four external deps carry **explorer‑verified source** (bytecode ↔ source
correspondence attested by Etherscan V2 / Blockscout). Source saved under `src/external/`.

| Dep | Proxy | Impl (verified) | Notes |
|---|---|---|---|
| **USDC** | `0x833589…` FiatTokenProxy | `0x2Ce6311d…` **FiatTokenV2_2** | Canonical Circle USDC on Base. Upgradeable + blacklist + pause (issuer‑controlled). |
| **cbBTC** | `0xcbb7c0…` FiatTokenProxy | `0x7458bfDC…` **FiatTokenV2_1** | Canonical Coinbase cbBTC. Same FiatToken template; upgradeable + blacklist + pause. |
| **Pyth Lazer** | `0xacea761c…` (EIP‑1967) | `0xbE065fB0…` **PythLazer** | Impl verified as "PythLazer". *Confirm the proxy is Pyth's canonical Base Lazer deployment (see UNRESOLVED).* |
| **MetaMask delegator** | — (7702 delegate) | `0x63c0c19a…` **EIP7702StatelessDeleGator** | Owner EOA's smart‑account code; verified. *Confirm byte‑identity with MetaMask's published Delegation Framework release (see UNRESOLVED).* |

Proxy → impl pointers were resolved from the actual storage slots
(EIP‑1967 for Pyth Lazer; `org.zeppelinos.proxy.implementation` for the FiatToken
proxies) and both resolved to the verified implementations above — i.e. the live proxies
point at the verified code, not at some other implementation.

## 3. Bespoke contracts embed OpenZeppelin v5 — but inlined, not separately deployed

Every Ryze contract's recovered error ABI contains the exact **OpenZeppelin v5** custom‑
error selectors — `OwnableUnauthorizedAccount (0x118cdaa7)`, `ReentrancyGuardReentrantCall
(0x3ee5aeb5)`, `ERC20InsufficientBalance (0xe450d38c)`, `SafeERC20FailedOperation
(0x5274afe7)`, `AccessControlUnauthorizedAccount (0xe2517d3f)`, plus `Ownable2Step`
behaviour on the factory. This strongly indicates the project built on OZ v5 for
Ownable / ERC20 / AccessControl / ReentrancyGuard / SafeERC20.

**These building blocks are compiled *into* each bespoke contract, not deployed as
separate audited libraries.** There is therefore **no separate on‑chain OZ deployment to
byte‑diff against** — the standard code cannot be integrity‑checked in isolation here. The
practical consequence for the audit: the *bespoke* logic (pool math, router intents,
oracle pricing, price stores, staking) is where a doctored or subtly‑modified "standard"
routine would hide, and it can only be checked by reading the recovered source +
simulation, not by a library diff. The two **delegatecall libraries** (`0xa8d7fa8d`,
`0x9d687bb7`) are wholly bespoke — no upstream original exists to compare them to.

## 4. What could not be integrity‑checked

- The Ryze contracts themselves (unverified; no source‑of‑truth to diff — the decompiled
  `src/` is the best available and is explicitly approximate).
- Canonicity of the Pyth Lazer and MetaMask‑delegator deployments against their vendors'
  published addresses/releases (flagged in `UNRESOLVED.md`).
