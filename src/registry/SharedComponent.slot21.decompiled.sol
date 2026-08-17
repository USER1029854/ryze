// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : SharedComponent (pool slot21; also factory 0xd613cc26) — authorizedPools; refs 0xD4b5DD
// Address  : 0x3006c3D7AA06D8702e5Bd14c0926262051297D6e  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 6983 bytes runtime, keccak256(runtime)=0xec04a23b622d5b6f18b79d072c379fc64eddd830cc9ee4e02483d84c4458b941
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
    uint256 public constant unresolved_574a6c22 = 990000000000000000;
    uint256 public constant WAD = 1000000000000000000;
    
    address public owner;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_g;
    address public unresolved_f41392a5;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_l;
    mapping(bytes32 => bytes32) storage_map_n;
    mapping(bytes32 => bytes32) storage_map_c;
    
    event Event_b2f8ab6d();
    error SafeCastOverflowedUintDowncast(uint8, uint256);
    event Event_a60fd4ec();
    event Event_9cf47d03();
    event Event_cf0b1b22();
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xa0ec0e57
    /// @custom:signature   resetSession(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function resetSession(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff), CustomError_6dfcc650());
        uint256 var_d = var_d + 0x60;
        var_e = keccak256(var_g);
        require(!(bytes1(storage_map_a[var_e] >> 0x80)), CustomError_6dfcc650());
        require(((var_d + 0x40) < var_d) | ((var_d + 0x40) > 0xffffffffffffffff), CustomError_6dfcc650());
        var_e = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_b[var_e] = 0;
        require(block.number > 0xffffffffffffffff, CustomError_6dfcc650());
        var_e = 0x6dfcc65000000000000000000000000000000000000000000000000000000000;
        storage_map_c[var_e] = (uint192(storage_map_c[var_e])) | (uint64(block.number));
        require(block.timestamp > 0xffffffff, CustomError_6dfcc650());
    }
    
    /// @custom:selector    0x80d433f5
    /// @custom:signature   Unresolved_80d433f5(address arg0, uint256 arg1, uint32 arg2, uint32 arg3, uint32 arg4, uint256 arg5, address arg6, uint256 arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint32", "bytes4", "int32"]
    /// @param              arg3 ["uint32", "bytes4", "int32"]
    /// @param              arg4 ["uint32", "bytes4", "int32"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_80d433f5(address arg0, uint256 arg1, uint32 arg2, uint32 arg3, uint32 arg4, uint256 arg5, address arg6, uint256 arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg0 - (address(arg0)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0xe0, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!address(arg0));
        require(arg2 - (uint32(arg2)));
        require(uint32(arg2));
        require(arg3 - (uint32(arg3)));
        require(!(uint32(arg3)), CustomError_c52a9bd3());
        require(!(arg1 > 0x0de0b6b3a7640000), CustomError_c52a9bd3());
        require(arg1 > 0x0de0b6b3a7640000, CustomError_c52a9bd3());
        require(arg4 - (uint32(arg4)));
        require(!uint32(arg4));
        require(arg7 - arg7);
        require(arg7);
        require(arg6 - (address(arg6)));
        require(!address(arg6));
        address var_a = address(arg0);
        storage_map_e[var_a] = arg1;
        require(arg2 - (uint32(arg2)));
        require(arg3 - (uint32(arg3)));
        storage_map_f[var_a] = (uint192(storage_map_f[var_a]) | (uint32(arg2))) | (uint32(arg3 << 0x20));
        require(arg4 - (uint32(arg4)));
        storage_map_f[var_a] = (uint32(arg4 << 0x40)) | (uint224(storage_map_f[var_a]));
        storage_map_g[var_a] = arg5;
        require(arg6 - (address(arg6)));
        storage_map_h[var_a] = (address(arg6)) | (uint96(storage_map_h[var_a]));
        require(arg7 - arg7);
        storage_map_h[var_a] = (bytes1(arg7 << 0xa0)) | (uint248(storage_map_h[var_a]));
        require(arg2 - (uint32(arg2)));
        require(arg3 - (uint32(arg3)));
        require(arg4 - (uint32(arg4)));
        require(arg6 - (address(arg6)));
        require(arg7 - arg7);
        emit Event_9cf47d03(address(arg0), arg1, uint32(arg2), uint32(arg3), uint32(arg4), arg5, address(arg6), arg7);
        require(arg7, CustomError_c52a9bd3());
        require(!arg1, CustomError_c52a9bd3());
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
    }
    
    /// @custom:selector    0x78d72daa
    /// @custom:signature   Unresolved_78d72daa(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, address arg8, address arg9, uint256 arg10) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg9 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    function Unresolved_78d72daa(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, uint256 arg7, address arg8, address arg9, uint256 arg10) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg6 - (address(arg6)));
        require(arg7 - arg7);
        require(arg8 - (address(arg8)));
        require(arg9 - (address(arg9)));
        require(arg10 > 0xffffffffffffffff);
        require(!(arg10 + 0x23) < msg.data.length);
        require(arg10  > 0xffffffffffffffff);
        require(((arg10 + (arg10  << 0x06)) + 0x24) > msg.data.length, CustomError_dd48e074());
        require(((var_a + 0x80) > 0xffffffffffffffff) | ((var_a + 0x80) < var_a), CustomError_dd48e074());
        uint256 var_a = var_a + 0x80;
        address var_b = msg.sender;
        require(!(bytes1(storage_map_i[var_b])), CustomError_dd48e074());
        require(!(bytes1(storage_map_i[var_b])), CustomError_dd48e074());
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a), CustomError_dd48e074());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0xe0;
        require(!(var_p), CustomError_dd48e074());
        require(((var_a + 0x60) < var_a) | ((var_a + 0x60) > 0xffffffffffffffff), CustomError_dd48e074());
        return abi.encodePacked(var_a.length, var_y, !(!var_z), (var_aa));
    }
    
    /// @custom:selector    0xd3c907a6
    /// @custom:signature   Unresolved_d3c907a6(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d3c907a6(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        unresolved_f41392a5 = (address(arg0)) | (uint96(unresolved_f41392a5));
        emit Event_cf0b1b22(address(arg0));
    }
    
    /// @custom:selector    0xb6d5f08f
    /// @custom:signature   Unresolved_b6d5f08f(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b6d5f08f(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0xeaa5999a
    /// @custom:signature   getSession(address arg0, address arg1) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getSession(address arg0, address arg1) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(((var_a + 0xe0) > 0xffffffffffffffff) | ((var_a + 0xe0) < var_a));
        uint256 var_a = var_a + 0xe0;
        require(((var_a + 0x60) < var_a) | ((var_a + 0x60) > 0xffffffffffffffff));
    }
    
    /// @custom:selector    0x19004385
    /// @custom:signature   Unresolved_19004385(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_19004385(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0x0792d513
    /// @custom:signature   poolConfigs(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function poolConfigs(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(storage_map_e[var_a], uint32(storage_map_f[var_a]), uint32(storage_map_f[var_a] >> 0x20), uint32(storage_map_f[var_a] >> 0x40), storage_map_g[var_a], address(storage_map_n[var_a]), (bytes1(storage_map_n[var_a] >> 0xa0)));
    }
    
    /// @custom:selector    0x50bc2e96
    /// @custom:signature   Unresolved_50bc2e96(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_50bc2e96(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c52a9bd3());
        address var_a = address(arg0);
        storage_map_e[var_a] = (bytes1(arg1)) | (uint248(storage_map_e[var_a]));
        emit Event_a60fd4ec(address(arg0), arg1);
    }
    
    /// @custom:selector    0x30ad9a88
    /// @custom:signature   Unresolved_30ad9a88(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_30ad9a88(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c52a9bd3());
        address var_a = address(arg0);
        storage_map_e[var_a] = (bytes1(arg1)) | (uint248(storage_map_e[var_a]));
        emit Event_b2f8ab6d(address(arg0), arg1);
    }
    
    /// @custom:selector    0xe66508aa
    /// @custom:signature   Unresolved_e66508aa(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e66508aa(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return abi.encodePacked(storage_map_e[var_a], uint64(storage_map_f[var_a]), uint32(storage_map_f[var_a] >> 0x40), uint32(storage_map_f[var_a] >> 0x60), (storage_map_f[var_a]) >> 0x80, address(storage_map_g[var_a]), (bytes1(storage_map_g[var_a] >> 0x80)));
    }
    
    /// @custom:selector    0x096db53b
    /// @custom:signature   Unresolved_096db53b(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, address arg7) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_096db53b(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, address arg7) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0100);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg5 - arg5);
        require(arg6 - (address(arg6)));
        require(arg7 - (address(arg7)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_e[var_a])), CustomError_6dfcc650());
        require(((var_c + 0xe0) > 0xffffffffffffffff) | ((var_c + 0xe0) < var_c), CustomError_6dfcc650());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xe0;
        require(!(var_l), CustomError_6dfcc650());
        require(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff), CustomError_6dfcc650());
        var_c = var_c + 0x60;
        var_a = keccak256(var_p);
        require(bytes1(storage_map_g[var_a] >> 0x80), CustomError_6dfcc650());
        require((block.timestamp - (uint32(storage_map_f[var_a] >> 0x40))) > block.timestamp, CustomError_6dfcc650());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(uint32(var_q) < (block.timestamp - (uint32(storage_map_f[var_a] >> 0x40))), CustomError_6dfcc650());
        require(address(var_r) == (address(arg6)), CustomError_6dfcc650());
        require(address(arg7) == (address(var_r)), CustomError_6dfcc650());
        require(arg5, CustomError_6dfcc650());
        require(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff), CustomError_6dfcc650());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x60;
        storage_map_e[var_a] = 0;
        require(block.number > 0xffffffffffffffff, CustomError_6dfcc650());
        var_a = 0x6dfcc65000000000000000000000000000000000000000000000000000000000;
        storage_map_f[var_a] = (uint192(storage_map_f[var_a])) | (uint64(block.number));
        require(block.timestamp > 0xffffffff, CustomError_6dfcc650());
        require(arg2 > 0x7fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_24775e06());
        require(arg2 == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_6dfcc650());
        require(arg5, CustomError_6dfcc650());
        require(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff), CustomError_6dfcc650());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        storage_map_e[var_a] = 0;
        require(block.number > 0xffffffffffffffff, CustomError_6dfcc650());
        var_a = 0x6dfcc65000000000000000000000000000000000000000000000000000000000;
        if (storage_map_g[var_a] >> 0x80) {
        }
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
    }
}