# UNRESOLVED — what remains genuinely open

Each item: what it is, what it could hide, and the evidence that currently bounds it.
Everything here is something the audit must resolve by other means (recovered source
reading, vendor docs, or asking the team); it could not be pinned from chain + bytecode alone.

## A. Source fidelity (all Ryze contracts are UNVERIFIED)

1. **No original source for any Ryze contract.** `src/…decompiled.sol` is heimdall output
   and is explicitly approximate: heimdall **merges distinct storage mappings** (e.g. the
   pool's `balanceOf`, `tokenIndex`, and router‑auth flag all render as `storage_map_a`),
   emits dispatcher artifacts (`require(msg.value)`), and reconstructs control flow.
   *Could hide:* off‑by‑one storage aliasing bugs, a guard that is actually inverted, an
   integer‑math error in the swap/mint invariant. *Bounded by:* per‑function simulation
   (`recovered/simulations/`), raw storage dumps (`state/`), and evmole selectors/arg‑types
   (`recovered/selectors/`) — behaviour is evidenced even where source is fuzzy. **Ground
   truth for re‑analysis: `recovered/bytecode/*.hex`.**

2. **Pool fee‑field → sink mapping (unconfirmed).** Slots 24–30 hold WAD fee/param values
   and there are three owner‑settable sinks (treasury/protocol/distribution) plus the
   router `feeCollector`. Which field feeds which sink is not decidable from decompilation.
   *Could hide:* a fee‑routing path that sends more than expected to an owner‑controlled
   sink. *Bounded by:* values in `state/config_state.md`; setters are all onlyOwner.

3. **`burnLPTokens` exact predicate.** Reverts `InvalidAuth` in simulation from both owner
   and a random caller; the decompiled body instead shows balance/flag checks. *Could
   hide:* who can actually burn LP and under what condition. *Bounded by:* it is not
   reachable by owner or an arbitrary EOA at snapshot (empirical).

4. **The pool's multi‑arg entrypoints `0x6700022e` / `0xa5bde596` (21 args, incl. a
   `uint8`) and `0xc1ea24f3` / `0xe30bc40a` (9 args).** heimdall marks them `pure`
   (likely preview/quote or revert stubs). *Could hide:* an alternate swap/quote path with
   different guards, or dead code. *Bounded by:* not called in the pool's recent tx history
   (only owner config calls + one initial mint appear); selectors/arg types recovered.

5. **PoolMathLib `0xa8d7fa8d` swap/mint invariant.** The exact formula and how the oracle
   price is combined with reserves/weights was not fully reverse‑engineered. *Could hide:*
   a rounding/precision or weight‑math flaw exploitable via crafted swaps. *Bounded by:*
   it is a delegatecalled, storage‑touching library over the pool reserves; decompiled
   source in `src/libraries/`.

## B. Off‑chain trust — Pyth Lazer (the whole pricing basis)

6. **Feed‑id correctness.** `feedConfigs` maps USDC→id **7**, cbBTC→id **397**, WETH→id
   **631**. Whether these Pyth Lazer feed ids are actually USDC/USD, cbBTC/USD, WETH/USD
   cannot be verified on‑chain. *Could hide:* an asset pointed at the wrong feed →
   systematic mis‑pricing of every swap while looking correctly configured. *Bounded by:*
   the live config values are recorded; heartbeat 3000 / deviation 100 are set uniformly.

7. **Trusted‑signer provenance.** The swap oracle trusts 4 keys (`0xfe2BB86a…`,
   `0xf813EF84…`, `0x0931A32d…`, `0x408c0495…`). Whether these are genuine Pyth Lazer
   publisher keys or **owner‑controlled keys** is unknown. *Could hide:* the "oracle" being
   effectively an owner‑signed price (the classic "separate key permitted to price cheaply"
   drain vector). *Bounded by:* they are owner‑settable (`setTrustedSigner`, onlyOwner);
   the oracle also calls the real Pyth Lazer verifier `0xacea761c`, so a signer alone may
   not suffice unless it is also a valid Lazer signer — the interaction needs source review.

8. **Signed‑update verification path.** Exact staleness/confidence/deviation enforcement
   inside the oracle's price‑ingestion (how it uses heartbeat 3000 / deviation 100, and
   the Pyth Lazer `verification_fee` flow) was not fully traced. *Could hide:* acceptance
   of stale or low‑confidence prices. *Bounded by:* `getQuote` reverts `PriceOracle_
   InvalidAnswer` as a pure view (pricing is genuinely pull‑based).

9. **The Pyth Lazer publisher network itself (off‑chain).** Decides what prices get signed.
   *Could hide:* upstream oracle manipulation/outage. *Bounded by:* Pyth Lazer is a known
   third‑party system (verified on‑chain verifier); this is inherited third‑party risk.

## C. Off‑chain trust — the intent/relayer layer

10. **EIP‑712 intent submitter / relayer.** The router has `swapNonces`/`joinNonces`,
    `eip712Domain`, and a `NotWhitelisted` error — implying user‑signed intents executed by
    some submitter, possibly whitelisted. Who signs intents, who relays them, and whether a
    whitelisted solver has privileged routing was not resolved. *Could hide:* a privileged
    relayer that can reorder/withhold/self‑deal intents. *Bounded by:* the router is
    onlyOwner‑administered; pricing still flows through the oracle.

## D. Vendor canonicity

11. **Pyth Lazer deployment canonicity.** `0xacea761c` (impl `0xbe065fb0`, verified
    "PythLazer") — confirm it is Pyth's official Base Lazer address, not a look‑alike.
12. **MetaMask delegator canonicity.** `0x63c0c19a…` verified as `EIP7702StatelessDeleGator`
    — confirm byte‑identity with MetaMask's published Delegation Framework release.

## E. Key‑holder identities (off‑chain, unknowable from chain)

13. **Owner `0x0A2C…` is one EIP‑7702 EOA** delegated to MetaMask's delegator. The actual
    private key holder(s), and any additional MetaMask delegations that could grant other
    parties signing power, are off‑chain. *Could hide:* the single point of total control
    being shared/managed in ways not visible on‑chain. *Bounded by:* on‑chain, all admin
    resolves to this one address.
14. **Recipient EOAs** `treasury 0x02210CF1`, `protocol 0xd7C006d0`, `distribution
    0x31D3a0`, router `feeCollector 0xbb0aB2b8` — plain EOAs; controllers unknown.

## F. Minor / structural

15. **`bigParam` slot 35 = 5,000,000×1e18** (set via `0xcbffa754`) — inferred cap; exact
    use unconfirmed.
16. **Interplay of the pricing satellites** — two PriceStore instances (slots 22/23), the
    SharedComponent (slot 21), the two Registry instances, and the OracleManager (slot 20)
    were each characterised, but the exact division of labour between them during a live
    swap was not fully traced. *Bounded by:* all are owner‑controlled and decompiled into
    `src/registry/` + `src/oracle/`; the authoritative *swap* price is the router's
    `oracle() = 0x379d` (Pyth Lazer).
17. **Sibling pool `0x22f902cE`** (byte‑identical to target) — not deep‑audited
    separately; whatever holds for the target holds for it, but its own reserves/params/
    authorized‑router state were not snapshotted.
