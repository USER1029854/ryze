# Live authority state — who holds power (snapshot block 50053911, 2026‑08‑16)

All values read directly from chain (`eth_call` / `eth_getStorageAt`). Machine‑readable
copy in `live_state.json`.

## The single point of control

**`0x0A2C3a5b964658EAC71819778A9429F1dd3071C2`** ("owner") is the admin of essentially
every contract in the system. It is an **EOA operating as an EIP‑7702 smart account**:
its code is `0xef0100 || 0x63c0c19a282a1B52b07dD5a65b58948A07DAE32B`, i.e. it delegates
to MetaMask's `EIP7702StatelessDeleGator` (verified; `src/external/EIP7702StatelessDeleGator/`).
Control therefore reduces to **whoever holds the EOA's key(s) / MetaMask delegations**.
No timelock, multisig, or governance sits between that key and the powers below.

| Contract | Owner / admin mechanism | Holder |
|---|---|---|
| Pool `0x40F3` | `Ownable` (`owner()`) | `0x0a2c` |
| Sibling pool `0x22f902cE` | `Ownable` | `0x0a2c` |
| Factory `0xdf97` | `Ownable2Step` (`owner()`, `pendingOwner()=0`) | `0x0a2c` |
| Router current `0x8e20` | `Ownable` | `0x0a2c` |
| Router old `0xCA8A` | `Ownable` | `0x0a2c` |
| Swap oracle `0x379d` | `Ownable` | `0x0a2c` |
| OracleManager `0xf3E9` | `AccessControl` `DEFAULT_ADMIN_ROLE` | `0x0a2c` (confirmed `hasRole`) |
| OracleManager `0xae9f` | `AccessControl` `DEFAULT_ADMIN_ROLE` | `0x0a2c` (confirmed `hasRole`) |
| PriceStores / registries `0x4548,0x3960,0x5523,0x4194,0x3006` | `Ownable` (storage slot1/slot0 = `0x0a2c`) | `0x0a2c` |
| LPStaking `0x5C6fBb85` | `AccessControl` `DEFAULT_ADMIN_ROLE` + `ADMIN_ROLE` | `0x0a2c` (both confirmed `hasRole`); `REWARD_DISTRIBUTOR_ROLE` for `0x0a2c` = false |

## Concrete powers of the owner (empirically confirmed by simulation)

Simulated from `0x0a2c` (succeeds) vs a random address (reverts
`OwnableUnauthorizedAccount`) — full matrix in `recovered/simulations/`:

- **Redirect fee sinks:** `updateAddresses(treasury, protocol, distribution)` on the pool — OK from owner.
- **Change fees / params:** `updateFees(uint,uint)` and `setParams` (`0x0ada9e86`, ≤20 % cap) — OK from owner.
- **Authorize / deauthorize routers:** `setAuthorizedRouter` (`0x1b76262a`, `0xb387cb65`) — OK from owner. A newly‑authorized router can call the pool's value‑moving functions.
- **Repoint pricing components:** `0x8b48b4de` (slot20 oracle), `0xa742ff2c` (price store), `0xc692a51a` (slot21 shared) — all OK from owner.
- **Flag/freeze LP accounts:** the onlyOwner router‑flag setters write the top byte of an account's LP‑balance slot (same predicate `isAuthorizedRouter` reads).
- **Swap oracle control:** `setOracle`, `setTrustedSigner`, feed config setters, `rescueERC20/rescueETH` — all onlyOwner on `0x379d`.
- **Ownership transfer / renounce:** `transferOwnership` OK; `renounceOwnership` OK (would brick all admin — including the ability to authorize routers).

## Router authorization (value‑path gate)

| Router | `isAuthorizedRouter` | Notes |
|---|---|---|
| `0x8e20A153…` | **true** | current; authorized 2026‑07‑22 |
| `0xCA8A097f…` | false | old; deauthorized 2026‑07‑22 (was authorized 2026‑04‑12) |

The pool's swap/burn/mint revert `InvalidAuth()` unless `msg.sender` is an authorized
router. Owner is *not* itself an authorized router (`isAuthorizedRouter(0x0a2c)=false`)
but can add one at will.

## Standing approvals

- Owner `0x0a2c` has granted **MAX LP allowance** to `0x5C6fBb85` (the staking contract)
  — `allowance(0x0a2c, 0x5C6fBb85) = 2^256‑1`. (Router `0x8e20` has 0 LP allowance from owner.)
- No non‑zero allowances found from the **pool** on its reserve tokens to the routers/spender
  at snapshot (pool moves reserves itself via SafeERC20, not via approvals).

## Custody

- **100 % of pool LP (totalSupply 2.0900…e18) is held by LPStaking `0x5C6fBb85`**
  (`totalStaked == balanceOf(LP, staking) == totalSupply`).
- Admin **cannot** pull the staked LP: `rescueERC20(poolLP,…)` reverts `InvalidToken()`
  (simulated). Admin *can* `rescueERC20` non‑LP tokens and run `emergencyWithdraw` (per‑staker).

## Off‑chain price authorities

- Swap oracle `0x379d` trusts **4 signer addresses** (all `isTrustedSigner=true`):
  `0xfe2BB86a…`, `0xf813EF84…`, `0x0931A32d…`, `0x408c0495…`. Set/removable by owner.
- Underlying verifier: Pyth Lazer proxy `0xacea761c` (impl `0xbe065fb0`).
