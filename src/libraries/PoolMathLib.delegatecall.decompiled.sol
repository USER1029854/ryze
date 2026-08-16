// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : PoolMathLib — DELEGATECALL target of pool (runs in pool storage context)
// Address  : 0xa8d7fa8dc3f026f1214919c3edf439718eae3919  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 3442 bytes runtime, keccak256(runtime)=0x2c23cd71b3b767b1f7288b7cf2bb5aab57406ea5f9649d6650f4bb9b1c6bd32e
// Tool     : heimdall-rs v0.9.2  `decompile --include-sol`
// Note     : Pool mint/burn/swap invariant math; empty own storage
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
    bytes32 store_a;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_c;
    
    error InvalidAmount();
    
    /// @custom:selector    0x1ebe5ba8
    /// @custom:signature   Unresolved_1ebe5ba8(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_1ebe5ba8(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(arg5 - arg5);
        require(!arg0, CustomError_35be3ac8());
        require(arg1 - store_a, CustomError_35be3ac8());
        require(!address(arg2));
        require(store_a > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (store_a << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (store_a << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (store_a << 0x05)) + 0x1f));
        require(store_a > 0xffffffffffffffff);
        require(0 < store_a);
        require(!0 < store_a);
        uint256 var_a = arg3;
        address var_g = address(this);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_70a08231(var_g); // staticcall
        require(arg5, CustomError_0abc123b());
        require(0 > (0 + (storage_map_c[0 + keccak256(var_a)])), CustomError_0abc123b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_d[0 + keccak256(var_a)] > (0 + (storage_map_c[0 + keccak256(var_a)])), CustomError_0abc123b());
        require((0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)]) > (0 + (storage_map_c[0 + keccak256(var_a)])), CustomError_334ee9a1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((((0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)]) * arg0) / ((0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)])) == arg0) | (!(0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)]))), CustomError_334ee9a1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!arg4, CustomError_334ee9a1());
        require(!(0 < (arg1)), CustomError_334ee9a1());
        require((((0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)]) * arg0) / arg4) < (0 + (arg1 + 0x20)), CustomError_334ee9a1());
        require(0x20 > ret0.length);
        require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        if (arg5) {
        }
        require(store_a > 0xffffffffffffffff, CustomError_c1ab6dc1());
    }
    
    /// @custom:selector    0x866de5f5
    /// @custom:signature   Unresolved_866de5f5(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_866de5f5(address arg0, uint256 arg1) public pure {
        require(0xa8d7fa8dc3f026f1214919c3edf439718eae3919 == address(this));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0300);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0140);
        require(((var_a + 0xa0) < var_a) | ((var_a + 0xa0) > 0xffffffffffffffff));
        uint256 var_a = var_a + 0xa0;
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg0 - (address(arg0)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffbc + msg.data.length) < 0x40);
    }
    
    /// @custom:selector    0x9b00081e
    /// @custom:signature   Unresolved_9b00081e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_9b00081e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3, uint256 arg4) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(arg5 - arg5);
        require(arg0 - store_a, CustomError_35be3ac8());
        require(!arg1);
        require(!address(arg2));
        require(0 < store_a);
        require(!0 < store_a);
        uint256 var_a = arg3;
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(storage_map_b[var_a]).Unresolved_70a08231(var_c); // staticcall
        require(arg5, CustomError_0abc123b());
        require(0 > (0 + (storage_map_c[0 + keccak256(var_a)])), CustomError_0abc123b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_d[0 + keccak256(var_a)] > (0 + (storage_map_c[0 + keccak256(var_a)])), CustomError_0abc123b());
        require((0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)]) > (0 + (storage_map_c[0 + keccak256(var_a)])), CustomError_bb55fd27());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + (storage_map_c[0 + keccak256(var_a)])) - (storage_map_d[0 + keccak256(var_a)])), CustomError_bb55fd27());
        require(!(0 < (arg0)), CustomError_bb55fd27());
        require(bytes1(storage_map_b[var_a] >> 0xa0) == 0x12, CustomError_bb55fd27());
        require(!(0x12 < (bytes1(storage_map_b[var_a] >> 0xa0))), CustomError_bb55fd27());
        require((bytes1(storage_map_b[var_a] >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee) > 0xff, CustomError_bb55fd27());
        require(bytes1((storage_map_b[var_a] >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee) > 0x4d, CustomError_bb55fd27());
        require(!(0x0a ** (bytes1((storage_map_b[var_a] >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee))), CustomError_bb55fd27());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((0x12 - (bytes1(storage_map_b[var_a] >> 0xa0))) > 0xff, CustomError_bb55fd27());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(0x12 - (storage_map_b[var_a] >> 0xa0)) > 0x4d, CustomError_bb55fd27());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + (arg0 + 0x20)) * (0x0a ** (bytes1(0x12 - (storage_map_b[var_a] >> 0xa0)))) / (0 + (arg0 + 0x20)) == (0x0a ** (bytes1(0x12 - (storage_map_b[var_a] >> 0xa0)))) | (!0 + (arg0 + 0x20))), CustomError_bb55fd27());
        require(0x20 > ret0.length);
        require(((var_g + 0x20) < var_g) | ((var_g + 0x20) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0x20;
        require(((var_g + 0x20) - var_g) < 0x20);
        require(arg5, CustomError_bb55fd27());
        require(!var_g.length, CustomError_bb55fd27());
        var_a = 0xbb55fd2700000000000000000000000000000000000000000000000000000000;
        require(!(0 < (arg0)), CustomError_c1ab6dc1());
        require(bytes1(storage_map_b[var_a] >> 0xa0) == 0x12, CustomError_c1ab6dc1());
        require(!(0x12 < (bytes1(storage_map_b[var_a] >> 0xa0))), CustomError_c1ab6dc1());
        require((bytes1(storage_map_b[var_a] >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee) > 0xff, CustomError_c1ab6dc1());
        require(bytes1((storage_map_b[var_a] >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee) > 0x4d, CustomError_c1ab6dc1());
        require(!(0x0a ** (bytes1((storage_map_b[var_a] >> 0xa0) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee))), CustomError_c1ab6dc1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((0x12 - (bytes1(storage_map_b[var_a] >> 0xa0))) > 0xff, CustomError_c1ab6dc1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(bytes1(0x12 - (storage_map_b[var_a] >> 0xa0)) > 0x4d, CustomError_c1ab6dc1());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!((0 + (arg0 + 0x20)) * (0x0a ** (bytes1(0x12 - (storage_map_b[var_a] >> 0xa0)))) / (0 + (arg0 + 0x20)) == (0x0a ** (bytes1(0x12 - (storage_map_b[var_a] >> 0xa0)))) | (!0 + (arg0 + 0x20))), CustomError_c1ab6dc1());
    }
}