// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : QuoterHelper — getPoolInfo + swap-math helper, referenced by SharedComponent slot6
// Address  : 0xD4b5DD638d09aB7b6Eb4Ec3490F02A96d0DD4100  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 13695 bytes runtime, keccak256(runtime)=0xc5f8407d9385cc5c6c5c8789f84ed4c354fc3c4dbbd51edddc742cd1ef900ee5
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
    error InvalidTokenPair();
    
    /// @custom:selector    0x06bfa938
    /// @custom:signature   getPoolInfo(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getPoolInfo(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require((0x0140 > 0xffffffffffffffff) | (0x0140 < 0x80));
        var_c = 0x0140;
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        uint256 var_c = var_c + 0x40;
        require(!address(arg0));
        (bool success, bytes memory ret0) = address(arg0).getAssetsLength(); // staticcall
        require(0 > 0xffffffffffffffff);
        require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        var_c = var_c + 0x20;
        require(0 > 0xffffffffffffffff);
        require(0 < 0);
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        require(0 < 0);
        uint256 var_n = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2ecc062d(var_n); // staticcall
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        var_c = var_c + 0xc0;
        require(0x80 > ret0.length);
        require(((var_c + 0x80) < var_c) | ((var_c + 0x80) > 0xffffffffffffffff));
        var_c = var_c + 0x80;
        require(((var_c + 0x80) - var_c) < 0x80);
        require(var_c.length - (address(var_c.length)));
        require(var_t - (bytes1(var_t)));
        (bool success, bytes memory ret0) = address(arg0).params(); // staticcall
        if (0xe0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x92ca4042
    /// @custom:signature   Unresolved_92ca4042(address arg0, address arg1, address arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_92ca4042(address arg0, address arg1, address arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!(address(arg0)), CustomError_8686656d());
        require(!(!address(arg1)), CustomError_8686656d());
        require(!(address(arg2)), CustomError_8686656d());
        require(address(arg2) == (address(arg1)), CustomError_8686656d());
        require(!(address(arg0)), CustomError_8686656d());
        require(!(!address(arg1)), CustomError_8686656d());
        require(!(address(arg2)), CustomError_8686656d());
        require(address(arg2) == (address(arg1)), CustomError_8686656d());
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), CustomError_8686656d());
    }
    
    /// @custom:selector    0x50d5912b
    /// @custom:signature   Unresolved_50d5912b(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_50d5912b(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(!address(arg0));
        (bool success, bytes memory ret0) = address(arg0).getAssetsLength(); // staticcall
        require(0 > 0xffffffffffffffff);
        require(((var_a + 0x20) < var_a) | ((var_a + 0x20) > 0xffffffffffffffff));
        var_a = var_a + 0x20;
        require(0 > 0xffffffffffffffff);
        require(0x20 > ret0.length);
        require(((var_a + 0x20) < var_a) | ((var_a + 0x20) > 0xffffffffffffffff));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
    }
    
    /// @custom:selector    0xdf068c77
    /// @custom:signature   Unresolved_df068c77(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_df068c77(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 - arg5);
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        uint256 var_a = var_a + 0x80;
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x77dade11
    /// @custom:signature   Unresolved_77dade11(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_77dade11(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1  > 0xffffffffffffffff);
        require(((arg1 + (arg1  << 0x05)) + 0x24) > msg.data.length);
        require(!address(arg0));
        require(!arg1 );
        (bool success, bytes memory ret0) = address(arg0).getAssetsLength(); // staticcall
        require(arg1  - 0, CustomError_ac731204());
        (bool success, bytes memory ret0) = address(arg0).totalSupply(); // staticcall
        require(!0);
        require(0 < 0);
        uint256 var_b = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2ecc062d(var_b); // staticcall
        require(!0, CustomError_bb55fd27());
        require(!(0 < (arg1 )), CustomError_bb55fd27());
        require(0 == 0x12, CustomError_bb55fd27());
        require(!(0x12 < 0), CustomError_bb55fd27());
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffee > 0xff, CustomError_bb55fd27());
        require(0xee > 0x4d, CustomError_bb55fd27());
        require(!0x789a400000000000000000000000000000000000000000000000000000000000, CustomError_bb55fd27());
        require(0x12 > 0xff, CustomError_bb55fd27());
        require(0x12 > 0x4d, CustomError_bb55fd27());
        require(!(((msg.data[0 + (arg1 + 0x24)] * 0x0de0b6b3a7640000) / (msg.data[0 + (arg1 + 0x24)]) == 0x0de0b6b3a7640000) | (!msg.data[0 + (arg1 + 0x24)])), CustomError_bb55fd27());
        require(0x80 > ret0.length);
        require(((var_g + 0x80) < var_g) | ((var_g + 0x80) > 0xffffffffffffffff));
        uint256 var_g = var_g + 0x80;
        require(((var_g + 0x80) - var_g) < 0x80);
        require(var_g.length - (address(var_g.length)));
        require(var_h - (bytes1(var_h)));
        require(0 < (arg1 ));
        var_b = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2ecc062d(var_b); // staticcall
        if (0x80 > ret0.length) {
        }
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_ac731204());
        require(!0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_ac731204());
        if (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc17 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) {
            return 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc17;
            if (0x20 > ret0.length) {
            }
            require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc17 > 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_c2f5625a());
        }
    }
    
    /// @custom:selector    0xec5c5867
    /// @custom:signature   Unresolved_ec5c5867(address arg0, uint256 arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ec5c5867(address arg0, uint256 arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(((var_a + 0x20) > 0xffffffffffffffff) | ((var_a + 0x20) < var_a), CustomError_c2f5625a());
        require(!(address(arg0)), CustomError_c2f5625a());
        require(!arg1, CustomError_c2f5625a());
    }
    
    /// @custom:selector    0x6d6d9f31
    /// @custom:signature   Unresolved_6d6d9f31(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_6d6d9f31(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 - arg5);
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a));
        uint256 var_a = var_a + 0x80;
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xfcff4547
    /// @custom:signature   Unresolved_fcff4547(address arg0, address arg1, address arg2, uint256 arg3) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_fcff4547(address arg0, address arg1, address arg2, uint256 arg3) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(!(address(arg0)), CustomError_8686656d());
        require(!(!address(arg1)), CustomError_8686656d());
        require(!(address(arg2)), CustomError_8686656d());
        require(address(arg2) == (address(arg1)), CustomError_8686656d());
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), CustomError_8686656d());
    }
    
    /// @custom:selector    0x5f555061
    /// @custom:signature   Unresolved_5f555061(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5f555061(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(!address(arg0));
        (bool success, bytes memory ret0) = address(arg0).getAssetsLength(); // staticcall
        require(0 < 0);
        uint256 var_b = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_2ecc062d(var_b); // staticcall
        require(arg1 > 0xffffffffffffffff);
        require(((var_e + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_e) | ((var_e + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_e = var_e + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(((0x04 + arg1) + 0x20) < (((0x04 + arg1) + 0x20) + (arg1 << 0x06)));
        require(((var_e + 0x40) > 0xffffffffffffffff) | ((var_e + 0x40) < var_e));
        require((arg1 + 0x20) - (address(arg1 + 0x20)));
        if (0 == (address(var_f))) {
        }
        if (0x80 > ret0.length) {
        }
        return 0;
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x2ead0386
    /// @custom:signature   Unresolved_2ead0386(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public pure returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_2ead0386(address arg0, address arg1, address arg2, uint256 arg3, uint256 arg4) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(address(arg0));
        require(address(arg1));
        require(address(arg2));
        require(!(address(arg2)) == (address(arg1)));
        require(!arg3);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        return 0;
    }
    
    /// @custom:selector    0xbb53ca64
    /// @custom:signature   Unresolved_bb53ca64(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_bb53ca64(address arg0, address arg1, uint256 arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        uint256 var_a = var_a + 0x40;
        require(!address(arg0));
        require(address(arg1));
        require(!arg2);
        (bool success, bytes memory ret0) = address(arg0).getAssetsLength(); // staticcall
        require(0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe);
        (bool success, bytes memory ret0) = address(arg0).params(); // staticcall
        require(!0);
        address var_g = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_427f91a6(var_g); // staticcall
        require(!0);
        require(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff > 0);
        var_g = 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_cf35bdd0(var_g); // staticcall
        require(((var_a + 0x60) < var_a) | ((var_a + 0x60) > 0xffffffffffffffff));
        var_a = var_a + 0x60;
        require(0 < 0x40);
        uint256 var_i = 0;
        (bool success, bytes memory ret0) = address(arg0).Unresolved_cf35bdd0(var_i); // staticcall
        require(!var_a.length);
        require(0xc0 > ret0.length);
        require(((var_a + 0xc0) < var_a) | ((var_a + 0xc0) > 0xffffffffffffffff));
        var_a = var_a + 0xc0;
        require(((var_a + 0xc0) - var_a) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(var_a.length - (address(var_a.length)));
        require(var_k - (bytes1(var_k)));
        if (((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a)) {
            require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a), CustomError_8686656d());
        }
        if (0x20 > ret0.length) {
        }
        if (0xe0 > ret0.length) {
        }
        if (0x20 > ret0.length) {
        }
    }
}