// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : PriceStoreLib — DELEGATECALL target of PriceStore family
// Address  : 0x9d687bb79caa27c7dd72d23cc546c0038bec6247  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 4478 bytes runtime, keccak256(runtime)=0x803faae342b5343581d472c2a09353dc431547c8b4688828087022db2ad289a0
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
    uint256 public constant WAD = 1000000000000000000;
    uint256 public constant unresolved_3407423e = 10000000000000000000;
    uint256 public constant MAX_SWAP_FEE_WAD = 200000000000000000;
    uint256 public constant unresolved_94ec8155 = 1000000000000000000000;
    uint256 public constant unresolved_574a6c22 = 990000000000000000;
    
    error CustomError_00000000();
    
    /// @custom:selector    0x6c71994f
    /// @custom:signature   Unresolved_6c71994f(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg22 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg23 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg24 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    function Unresolved_6c71994f(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0340);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require((msg.data.length - 0xc4) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg6 - (address(arg6)));
        require(arg7 - (bytes1(arg7)));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7c) < 0xe0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg14 - arg14);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0 + (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7c)) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg20 > 0xffffffffffffffff);
        require(arg20 > 0xffffffffffffffff);
        require(((var_a + (uint248(((arg20 << 0x05) + 0x20) + 0x1f))) < var_a) | ((var_a + (uint248(((arg20 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248(((arg20 << 0x05) + 0x20) + 0x1f));
        require((0x20 + (0x04 + arg20)) < ((0x04 + arg20) + (arg20 << 0x06) + 0x20));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require((0x20 + (arg20)) - (address(0x20 + (arg20))));
        require(arg21 - (address(arg21)));
        require(arg22 - (address(arg22)));
        require(arg23 - (address(arg23)));
        require(arg24 - (address(arg24)));
        require(arg25 - arg25);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
    }
    
    /// @custom:selector    0x1673ce4a
    /// @custom:signature   Unresolved_1673ce4a(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["uint256", "bytes32", "int256"]
    /// @param              arg19 ["uint256", "bytes32", "int256"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg22 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg23 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg24 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    function Unresolved_1673ce4a(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0340);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require((msg.data.length - 0xc4) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg6 - (address(arg6)));
        require(arg7 - (bytes1(arg7)));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7c) < 0xe0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg14 - arg14);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0 + (msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7c)) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg20 > 0xffffffffffffffff);
        require(arg20 > 0xffffffffffffffff);
        require(((var_a + (uint248(((arg20 << 0x05) + 0x20) + 0x1f))) < var_a) | ((var_a + (uint248(((arg20 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248(((arg20 << 0x05) + 0x20) + 0x1f));
        require((0x20 + (0x04 + arg20)) < ((0x04 + arg20) + (arg20 << 0x06) + 0x20));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require((0x20 + (arg20)) - (address(0x20 + (arg20))));
        require(arg21 - (address(arg21)));
        require(arg22 - (address(arg22)));
        require(arg23 - (address(arg23)));
        require(arg24 - (address(arg24)));
        require(arg25 - arg25);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
    }
    
    /// @custom:selector    0x719d393a
    /// @custom:signature   Unresolved_719d393a(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    function Unresolved_719d393a(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11) public pure {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        require(arg6 - (address(arg6)));
        require(arg7 - (bytes1(arg7)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7c + msg.data.length) < 0xc0);
    }
    
    /// @custom:selector    0x5a0cbac1
    /// @custom:signature   Unresolved_5a0cbac1(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    function Unresolved_5a0cbac1(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public pure {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x01a0);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg6 - (address(arg6)));
        require(arg7 - (bytes1(arg7)));
        require(arg12 > 0xffffffffffffffff);
        require(arg12 > 0xffffffffffffffff);
        require(((var_a + (uint248(((arg12 << 0x05) + 0x20) + 0x1f))) < var_a) | ((var_a + (uint248(((arg12 << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248(((arg12 << 0x05) + 0x20) + 0x1f));
        require((0x20 + (0x04 + arg12)) < ((0x04 + arg12) + (arg12 << 0x06) + 0x20));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require((0x20 + (arg12)) - (address(0x20 + (arg12))));
        if (address(var_a.length) == (address(var_q))) {
        }
    }
}