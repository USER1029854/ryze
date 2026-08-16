# LPStaking (0x5C6fBb85) — drain-path simulation (eth_call @ current state)

| Call | from OWNER/ADMIN (0x0a2c) | from UNPRIV (0x1111..) | Meaning |
|---|---|---|---|
| `rescueERC20(poolLP, owner, 1e18)` | **REVERT `InvalidToken()` (0xc1ab6dc1)** | REVERT `AccessControlUnauthorizedAccount` | Staked pool-LP is **protected**: admin cannot rescue the staking token |
| `rescueERC20(USDC, owner, 1)` | **OK** | REVERT `AccessControlUnauthorizedAccount` | Admin CAN pull non-LP tokens (e.g. reward tokens) held by the contract |
| `emergencyWithdraw()` | OK (returns caller's own stake) | REVERT `InvalidAmount()` | Per-staker exit, not an admin drain |

Conclusion: the LPStaking contract holds 100% of pool LP but the admin (`0x0a2c`)
**cannot** extract the staked LP via `rescueERC20`. The residual custody risk on the
LP sits at the pool/oracle level (authorized-router swaps priced by the owner-controlled
oracle), not in this staking contract's rescue path.
