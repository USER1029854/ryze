// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : PoolDeployer — CREATE's pool instances (single fn, called by factory)
// Address  : 0xCa9a66Ab8E6cf6CBfc60dE98b3E2588fa1B713C3  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 19148 bytes runtime, keccak256(runtime)=0x9c618968d2c953fd3a9d95cb930927f33e8985d10767027ba9a682e09cb8cdc2
// Tool     : heimdall-rs v0.9.2  `decompile --include-sol`
// Note     : —
// ---------------------------------------------------------------------
// CAVEAT: heimdall reconstructs control flow and MERGES distinct storage
// mappings/vars (e.g. it renders several different mappings as one
// `storage_map_a`). Spurious `require(msg.value)` / msg.data.length lines
// are dispatcher artifacts. Use this for STRUCTURE (external calls,
// delegatecalls, onlyOwner/auth guards, reentrancy locks) and confirm
// BEHAVIOR against:
//   /recovered/simulations/  (empirical eth_call from arbitrary senders)
//   /state/                  (raw storage dumps, live authority/config)
//   /recovered/abi/          (evmole selectors+arg types, heimdall ABI)
// =====================================================================

// SPDX-License-Identifier: MIT
pragma solidity >=0.8.0;

/// @title            Decompiled Contract
/// @author           Jonathan Becker <jonathan@jbecker.dev>
/// @custom:version   heimdall-rs v0.9.2
///
/// @notice           This contract was decompiled using the heimdall-rs decompiler.
///                     It was generated directly by tracing the EVM opcodes from this contract.
///                     As a result, it may not compile or even be valid solidity code.
///                     Despite this, it should be obvious what each function does. Overall
///                     logic should have been preserved throughout decompiling.
///
/// @custom:github    You can find the open-source decompiler here:
///                       https://heimdall.rs

contract DecompiledContract {
    
    /// @custom:selector    0x5d726ca4
    /// @custom:signature   Unresolved_5d726ca4(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, address arg13, address arg14, address arg15, address arg16, address arg17) public payable returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg14 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg15 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg16 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg17 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d726ca4(uint256 arg0, uint256 arg1, address arg2, address arg3, address arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, address arg13, address arg14, address arg15, address arg16, address arg17) public payable returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0240);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(arg3 - (address(arg3)));
        require(arg4 - (address(arg4)));
        require(arg5 > 0xffffffffffffffff);
        require(!(arg5 + 0x23) < msg.data.length);
        require(arg5  > 0xffffffffffffffff);
        require(((arg5 + (arg5  << 0x06)) + 0x24) > msg.data.length);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c + msg.data.length) < 0xe0);
        require(arg13 - (address(arg13)));
        require(arg14 - (address(arg14)));
        require(arg15 - (address(arg15)));
        require(arg16 - (address(arg16)));
        require(arg17 - (address(arg17)));
        require((0x47f0 > 0xffffffffffffffff) | (0x47f0 < 0x80));
        require(0 < (arg5 ));
        require(msg.data[arg5 + 0x24] - (address(msg.data[arg5 + 0x24])));
        require(arg8 - arg8);
        assembly { addr := create(0, 0x80, ((uint248(0x1f + (arg1)) + ((uint248(0x1f + (arg0)) + 0x4a30) + 0x20) + 0x20) + 0x20) - 0x80) }
        require(!240);
        return address(240);
    }
}