# Artifact 1 — Complete external entry-point enumeration

Mechanically enumerated with **evmole** from runtime bytecode (selectors + arg types + mutability), names
resolved via openchain/heimdall, **guards confirmed empirically by `eth_call` from an unprivileged address**
(`0x1111…1111`) against live state (block ~50.07M). `view`/`pure` = read-only (no state write; their role is in
Artifact 2). Every state-changing selector is listed with the guard that stopped an arbitrary caller and why it
isn't exploitable, or a note that it is reachable (analysed in Artifact 2 / Findings).

## RyzePool (TARGET) — `0x40F3DAaE59BfE03f9Fb019Bb089Bb0C381DE27Cf`
**Totals: 467 entry points across 17 contracts — 199 state-changing, 268 read-only.**

62 entry points: 29 state-changing, 33 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x032e6d01` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x095ea7b3` | approve | nonpayable | revert custom 0x94280d62 | reverts (arg/state guard); see Artifact 2 |
| `0x0a0a4189` | burnLPTokens | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0x0ada9e86` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x181f444e` | — | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0x1b76262a` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x23b872dd` | transferFrom | nonpayable | revert custom 0xe602df05 | reverts (arg/state guard); see Artifact 2 |
| `0x25454dc7` | — | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0x327d4ca5` | — | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0x334c1439` | updateAddresses | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x6700022e` | — | nonpayable | revert custom 0x85e28eb8 | reverts (arg/state guard); see Artifact 2 |
| `0x6abcbd36` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x6db79437` | updateFees | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x73626108` | — | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0x7a0bcd2b` | — | nonpayable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |
| `0x8b48b4de` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x9520657f` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xa5bde596` | — | nonpayable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0xa742ff2c` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xa8619732` | — | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0xa9059cbb` | transfer | nonpayable | revert custom 0xec442f05 | reverts (arg/state guard); see Artifact 2 |
| `0xb387cb65` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xc1ea24f3` | — | nonpayable | revert custom 0xa5ea1ca2 | reverts (arg/state guard); see Artifact 2 |
| `0xc692a51a` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xcba0ae93` | initialize | nonpayable | InvalidConfig | already initialized / config guard (simulated) |
| `0xcbffa754` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xe30bc40a` | — | nonpayable | InvalidAuth | router/authorized-caller gated — reverts InvalidAuth for owner+unpriv (simulated) |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>33 read-only getters</summary>

`0x0676c1b7` protocolAddress, `0x06fdde03` name, `0x0b76aebe` upgradeProposal, `0x17832567`, `0x18160ddd` totalSupply, `0x1f3af16b`, `0x20786fd0`, `0x21693af5`, `0x2ecc062d`, `0x313ce567` decimals, `0x31611e3d`, `0x37fb7e21` distributionAddress, `0x4219dc40` poolFactory, `0x427f91a6` tokenIndex, `0x4c2596be`, `0x61d027b3` treasury, `0x70a08231` balanceOf, `0x7a2f2eef`, `0x8da5cb5b` owner, `0x8dc4e472`, `0x94e3b8e3`, `0x95d89b41` symbol, `0x9c7d90e1`, `0x9f68d249`, `0xa89d490c` getAssetsLength, `0xc581dedd`, `0xcf35bdd0` assets, `0xcff0ab96` params, `0xd613cc26`, `0xdd62ed3e` allowance, `0xe1643f55`, `0xea6b3bbb`, `0xedec0530` isAuthorizedRouter
</details>

## MultiHopRouter (current) — `0x8e20A1534a204DE569E9d62D410c19795b81DF70`
42 entry points: 23 state-changing, 19 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x3d5c936d` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x3f7c4547` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x553903b6` | — | nonpayable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0x5eeed917` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x6bd68164` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7adbf973` | setOracle | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7cb7e610` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0x806da666` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x8aaf2a21` | setIntentFee | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x8b4a6f23` | setMaxHops | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x8ba49229` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x948e286b` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0xa265f1fd` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0xa42dce80` | setFeeCollector | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xa6a491ff` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0xb83fa01b` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0xba53bc31` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xbfdad62e` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xc8e3860b` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xcc2a8874` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xe3c4cab4` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>19 read-only getters</summary>

`0x10088577`, `0x10b7f7b8`, `0x1541105d`, `0x1c9020db`, `0x1f0f4037`, `0x3f888cbb` maxHops, `0x5993f716` swapNonces, `0x65fcc13b`, `0x70fb0430` joinNonces, `0x736f41a2`, `0x7dc0d1d0` oracle, `0x84b0196e` eip712Domain, `0x8da5cb5b` owner, `0x90bf91db`, `0x9e74bc3d`, `0xc415b95c` feeCollector, `0xc45a0155` factory, `0xc980c217`, `0xd44c1563`
</details>

## MultiHopRouter (old) — `0xCA8A097f627ef41Be12EbF7433F5B6b8A114D77b`
36 entry points: 19 state-changing, 17 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x3af2dc3e` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x5eeed917` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x61c2145a` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7adbf973` | setOracle | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x806da666` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x83026f21` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0x8aaf2a21` | setIntentFee | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x8b4a6f23` | setMaxHops | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x919f1801` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0x93bc1937` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0xa42dce80` | setFeeCollector | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xba53bc31` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xbfdad62e` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xc8e3860b` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xe3c4cab4` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0xe428d25c` | — | payable | revert custom 0x584a7938 | reverts (arg/state guard); see Artifact 2 |
| `0xf155123d` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>17 read-only getters</summary>

`0x10b7f7b8`, `0x1541105d`, `0x1f0f4037`, `0x3d1cddc3`, `0x3f888cbb` maxHops, `0x5993f716` swapNonces, `0x65fcc13b`, `0x70fb0430` joinNonces, `0x736f41a2`, `0x7dc0d1d0` oracle, `0x84b0196e` eip712Domain, `0x8da5cb5b` owner, `0x90bf91db`, `0x9e74bc3d`, `0xc415b95c` feeCollector, `0xc45a0155` factory, `0xd44c1563`
</details>

## PythLazerPriceOracle — `0x379dDf0B33aEf387426Bb9d30990A6c8CE3479F2`
21 entry points: 9 state-changing, 12 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x099a04e5` | rescueETH | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xb2118a8d` | rescueERC20 | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xb5db2d78` | — | payable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0xbacf9946` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xe224aa00` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xedb1e47a` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xfdf2ed1e` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>12 read-only getters</summary>

`0x06fdde03` name, `0x220225e4`, `0x442082fa` feedConfigs, `0x5d7b5ddc`, `0x84ee4a60` pythLazer, `0x8da5cb5b` owner, `0x9efd6f72` getAssetDecimals, `0xb939b830`, `0xba860033` getQuote, `0xc8ccca23`, `0xd3d92127` isTrustedSigner, `0xd52d1205`
</details>

## OracleManager (pool) — `0xf3E9deFa5Be4014bDc1E9FEa5BcaCabcb74E5b6A`
55 entry points: 9 state-changing, 46 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x147e291f` | toggleEmergencyPause | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0x2f2ff15d` | grantRole | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x36568abe` | renounceRole | nonpayable | revert custom 0x6697b232 | reverts (arg/state guard); see Artifact 2 |
| `0x4479091d` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0x808dc47e` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0x872f56ef` | — | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x91846bab` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0xae12b175` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0xd547741f` | revokeRole | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |

<details><summary>46 read-only getters</summary>

`0x01ffc9a7` supportsInterface, `0x04f171e9`, `0x07fe30a6`, `0x099e9d63`, `0x0bd85e1b`, `0x15a27c99`, `0x16eacf2b`, `0x1ec473db`, `0x20df4359` EMERGENCY_ROLE, `0x248a9ca3` getRoleAdmin, `0x27c830a9` emergencyPaused, `0x2845c16a`, `0x28ab2c9b`, `0x2a7ea33b`, `0x2ee384cb`, `0x38a80447`, `0x38b2718e`, `0x44f196b9`, `0x672ba933`, `0x73878d35`, `0x76baac34`, `0x79502c55` config, `0x91d14854` hasRole, `0x94444b48`, `0x9b521931`, `0x9e422447` clamp, `0xa217fddf` DEFAULT_ADMIN_ROLE, `0xa4d19feb` CONFIG_ROLE, `0xa85b4e0f`, `0xaab3d0d5`, `0xb0459ca2`, `0xb1319812`, `0xb86ec9e7`, `0xbcf44cab`, `0xc3257131`, `0xc5a0bad5`, `0xcd882ace`, `0xdac0eb07` B, `0xe065d193`, `0xe093a157` abs, `0xe1966fc4`, `0xe1b9b1c4`, `0xebf279d3`, `0xf1443da0`, `0xf6392d22`, `0xf8294c5d`
</details>

## OracleManager (createArg) — `0xae9fe22cad4f3d9012d38c69a22675e0e4ed9757`
55 entry points: 9 state-changing, 46 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x147e291f` | toggleEmergencyPause | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0x2f2ff15d` | grantRole | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x36568abe` | renounceRole | nonpayable | revert custom 0x6697b232 | reverts (arg/state guard); see Artifact 2 |
| `0x4479091d` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0x808dc47e` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0x872f56ef` | — | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x91846bab` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0xae12b175` | — | nonpayable | revert custom 0x82b42900 | reverts (arg/state guard); see Artifact 2 |
| `0xd547741f` | revokeRole | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |

<details><summary>46 read-only getters</summary>

`0x01ffc9a7` supportsInterface, `0x04f171e9`, `0x07fe30a6`, `0x099e9d63`, `0x0bd85e1b`, `0x15a27c99`, `0x16eacf2b`, `0x1ec473db`, `0x20df4359` EMERGENCY_ROLE, `0x248a9ca3` getRoleAdmin, `0x27c830a9` emergencyPaused, `0x2845c16a`, `0x28ab2c9b`, `0x2a7ea33b`, `0x2ee384cb`, `0x38a80447`, `0x38b2718e`, `0x44f196b9`, `0x672ba933`, `0x73878d35`, `0x76baac34`, `0x79502c55` config, `0x91d14854` hasRole, `0x94444b48`, `0x9b521931`, `0x9e422447` clamp, `0xa217fddf` DEFAULT_ADMIN_ROLE, `0xa4d19feb` CONFIG_ROLE, `0xa85b4e0f`, `0xaab3d0d5`, `0xb0459ca2`, `0xb1319812`, `0xb86ec9e7`, `0xbcf44cab`, `0xc3257131`, `0xc5a0bad5`, `0xcd882ace`, `0xdac0eb07` B, `0xe065d193`, `0xe093a157` abs, `0xe1966fc4`, `0xe1b9b1c4`, `0xebf279d3`, `0xf1443da0`, `0xf6392d22`, `0xf8294c5d`
</details>

## PriceStore slot22 — `0x4548b52aac9E6b7702024e253046eBf1fa683994`
17 entry points: 13 state-changing, 4 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x0ad19894` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x20d40ca0` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x367d4e4d` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x3963f158` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x431db7f7` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x485cc955` | initialize | nonpayable | InvalidInitialization | already initialized — one-shot (simulated) |
| `0x578bd2b2` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7995aa0c` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x7e72c7d7` | deregisterPool | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xabd90846` | registerPool | nonpayable | NotPoolRegistrar | only poolRegistrar/owner (simulated) |
| `0xd3739166` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>4 read-only getters</summary>

`0x05d23d2e`, `0x8da5cb5b` owner, `0x941723cc` poolRegistrar, `0xe816b393` authorizedPools
</details>

## PriceStore slot23 — `0x396050EE087457bF0BBb096309163d3e0554ED83`
17 entry points: 13 state-changing, 4 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x0ad19894` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x20d40ca0` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x367d4e4d` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x3963f158` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x431db7f7` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x485cc955` | initialize | nonpayable | InvalidInitialization | already initialized — one-shot (simulated) |
| `0x578bd2b2` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7995aa0c` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x7e72c7d7` | deregisterPool | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xabd90846` | registerPool | nonpayable | NotPoolRegistrar | only poolRegistrar/owner (simulated) |
| `0xd3739166` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>4 read-only getters</summary>

`0x05d23d2e`, `0x8da5cb5b` owner, `0x941723cc` poolRegistrar, `0xe816b393` authorizedPools
</details>

## Registry (factory) — `0x552338adae47906FBE6DB76Bc8CC776958EF5621`
15 entry points: 12 state-changing, 3 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x20d40ca0` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x367d4e4d` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x3963f158` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x431db7f7` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x485cc955` | initialize | nonpayable | InvalidInitialization | already initialized — one-shot (simulated) |
| `0x578bd2b2` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7995aa0c` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x7e72c7d7` | deregisterPool | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xabd90846` | registerPool | nonpayable | NotPoolRegistrar | only poolRegistrar/owner (simulated) |
| `0xd3739166` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>3 read-only getters</summary>

`0x8da5cb5b` owner, `0x941723cc` poolRegistrar, `0xe816b393` authorizedPools
</details>

## Registry (early) — `0x419469e6Ee21C4497cb3FFE0B8C4885CF0639ED1`
15 entry points: 12 state-changing, 3 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x20d40ca0` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x367d4e4d` | — | nonpayable | revert custom 0xe9725732 | reverts (arg/state guard); see Artifact 2 |
| `0x3963f158` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x431db7f7` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x485cc955` | initialize | nonpayable | InvalidInitialization | already initialized — one-shot (simulated) |
| `0x578bd2b2` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x7995aa0c` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x7e72c7d7` | deregisterPool | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xabd90846` | registerPool | nonpayable | NotPoolRegistrar | only poolRegistrar/owner (simulated) |
| `0xd3739166` | — | nonpayable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>3 read-only getters</summary>

`0x8da5cb5b` owner, `0x941723cc` poolRegistrar, `0xe816b393` authorizedPools
</details>

## SharedComponent — `0x3006c3D7AA06D8702e5Bd14c0926262051297D6e`
19 entry points: 8 state-changing, 11 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x096db53b` | — | nonpayable | revert custom 0xdd48e074 | reverts (arg/state guard); see Artifact 2 |
| `0x30ad9a88` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x50bc2e96` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x80d433f5` | — | nonpayable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0xa0ec0e57` | resetSession | nonpayable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0xd3c907a6` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>11 read-only getters</summary>

`0x00d7fad1`, `0x0792d513` poolConfigs, `0x19004385`, `0x574a6c22`, `0x6a146024` WAD, `0x78d72daa`, `0x8da5cb5b` owner, `0xb6d5f08f`, `0xe66508aa`, `0xeaa5999a` getSession, `0xf41392a5`
</details>

## PoolFactory — `0xdf97b25a935eb72378e0c2d4dc15955ece612b49`
51 entry points: 14 state-changing, 37 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x1da730a6` | removePoolCreator | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x3808ee41` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x57581511` | addQuoteToken | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x5b4426dc` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x715018a6` | renounceOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x79ba5097` | acceptOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0x8c2d741c` | addPoolCreator | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xa47bd76d` | — | nonpayable | revert Error("FACTORY: Not authorized feeder") | reverts (arg/state guard); see Artifact 2 |
| `0xae1d3ed8` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xaf35653f` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xc9f6b527` | removeQuoteToken | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xe27e8482` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xe9b2375b` | — | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |
| `0xf2fde38b` | transferOwnership | nonpayable | OwnableUnauthorizedAccount | onlyOwner — reverts for non-owner (simulated) |

<details><summary>37 read-only getters</summary>

`0x0676c1b7` protocolAddress, `0x158b88ad`, `0x166d10cc`, `0x1c3913fc`, `0x20786fd0`, `0x20a2de27`, `0x2ad37089`, `0x2c9115c7` quoteTokens, `0x2d2ca5dc`, `0x3e805f0b`, `0x5b16ebb7` isPool, `0x5c24cf50`, `0x6a146024` WAD, `0x6d86b478` getQuoteTokens, `0x703d13e1`, `0x70f2f216`, `0x71da6753`, `0x7d7d8dab`, `0x8271017d`, `0x8c979c1b` getTreasuryInventoryCount, `0x8d758520`, `0x8da5cb5b` owner, `0x8eec5d70` getPoolCount, `0x9a3a0939`, `0x9a93917c` getIsPool, `0x9a94775d` isPoolCreator, `0xac4afa38` pools, `0xc6786f86`, `0xc6c1decd` poolCreator, `0xc8c2c29a` isQuoteToken, `0xd0c3e675`, `0xd141284a`, `0xd5ed6e95` authorizedFeeders, `0xd613cc26`, `0xd88ff1f4` getAllPools, `0xe30c3978` pendingOwner, `0xe9d1b19c`
</details>

## PoolDeployer — `0xCa9a66Ab8E6cf6CBfc60dE98b3E2588fa1B713C3`
1 entry points: 1 state-changing, 0 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x5d726ca4` | — | nonpayable | revert custom 0x1e4fbdf7 | reverts (arg/state guard); see Artifact 2 |

## LPStaking — `0x5C6fBb8551E632dFA07DF3FcD98d1f3AA4F11252`
38 entry points: 16 state-changing, 22 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x0230ed15` | whitelistRewardToken | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x2e17de78` | unstake | nonpayable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |
| `0x2ee40908` | stakeFor | nonpayable | custom_d92e233d | reverts (arg/state guard); see Artifact 2 |
| `0x2f2ff15d` | grantRole | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x36568abe` | renounceRole | nonpayable | revert custom 0x6697b232 | reverts (arg/state guard); see Artifact 2 |
| `0x3d509c97` | removeRewardToken | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x400d18c5` | — | nonpayable | OnlyRouter | only the authorized router (simulated) |
| `0x80e59f8d` | — | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0x8dcb4061` | stakeAll | nonpayable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |
| `0xa694fc3a` | stake | nonpayable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |
| `0xa8031a1d` | distributeRewards | nonpayable | revert custom 0x2c9f5c64 | reverts (arg/state guard); see Artifact 2 |
| `0xb2118a8d` | rescueERC20 | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0xc0d78655` | setRouter | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0xd547741f` | revokeRole | nonpayable | AccessControlUnauthorized | AccessControl role-gated (simulated) |
| `0xdb2e21bc` | emergencyWithdraw | nonpayable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |
| `0xf1e42ccd` | claimRewards | nonpayable | custom_d92e233d | reverts (arg/state guard); see Artifact 2 |

<details><summary>22 read-only getters</summary>

`0x01ffc9a7` supportsInterface, `0x16934fc4` stakes, `0x16f0115b` pool, `0x218614a5`, `0x248a9ca3` getRoleAdmin, `0x32e4bb0a` REWARD_DISTRIBUTOR_ROLE, `0x416a441a` getEligibleBalance, `0x5225f987` whitelistedRewardTokens, `0x640fbc42`, `0x664a6ff3` totalDistributedByToken, `0x75b238fc` ADMIN_ROLE, `0x7a27db57` getPendingRewards, `0x7a766460` getStake, `0x817b1cd2` totalStaked, `0x91d14854` hasRole, `0xa217fddf` DEFAULT_ADMIN_ROLE, `0xb32b53ab`, `0xbfc36066`, `0xd7b50d24`, `0xe7cf69b5`, `0xf1ae9a0e` getTotalEligible, `0xf887ea40` router
</details>

## PoolMathLib (delegatecall) — `0xa8d7fa8dc3f026f1214919c3edf439718eae3919`
3 entry points: 3 state-changing, 0 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x1ebe5ba8` | — | payable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |
| `0x866de5f5` | — | payable | revert: execution reverted | reverts (arg/state guard); see Artifact 2 |
| `0x9b00081e` | — | payable | InvalidAmount | reachable but gated by caller's own balance/args (operates on caller funds) |

## PriceStoreLib (delegatecall) — `0x9d687bb79caa27c7dd72d23cc546c0038bec6247`
9 entry points: 9 state-changing, 0 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|
| `0x1673ce4a` | — | payable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x3407423e` | — | payable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0x3d8922bc` | MAX_SWAP_FEE_WAD | payable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0x574a6c22` | — | payable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0x5a0cbac1` | — | payable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x6a146024` | WAD | payable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |
| `0x6c71994f` | — | payable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x719d393a` | — | payable | custom_0abc123b | reachable; reverts without authorized-pool price context |
| `0x94ec8155` | — | payable | OK | **REACHABLE — no auth revert**; see Artifact 2 / Findings |

## QuoterHelper — `0xD4b5DD638d09aB7b6Eb4Ec3490F02A96d0DD4100`
11 entry points: 0 state-changing, 11 read-only.

| selector | name | mut | unprivileged-caller result | guard / why not exploitable |
|---|---|---|---|---|

<details><summary>11 read-only getters</summary>

`0x06bfa938` getPoolInfo, `0x2ead0386`, `0x50d5912b`, `0x5f555061`, `0x6d6d9f31`, `0x77dade11`, `0x92ca4042`, `0xbb53ca64`, `0xdf068c77`, `0xec5c5867`, `0xfcff4547`
</details>
