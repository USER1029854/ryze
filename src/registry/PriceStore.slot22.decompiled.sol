// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : PriceStore/PoolRegistry (pool slot22) — registerPool/authorizedPools; delegatecalls 0x9d68 lib
// Address  : 0x4548b52aac9E6b7702024e253046eBf1fa683994  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 7981 bytes runtime, keccak256(runtime)=0x5a1acae02b256dbb35f1e26c58a0aa10940813de1fa54b2405f82b444303c772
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
    mapping(bytes32 => bytes32) storage_map_a;
    bytes32 store_b;
    address public poolRegistrar;
    address public owner;
    
    event OwnershipTransferred(address, address);
    error OwnableInvalidOwner(address);
    event PoolDeregistered(address);
    event Event_2fb5554c();
    event Initialized(uint64);
    event PoolRegistered(address, address);
    
    /// @custom:selector    0x05d23d2e
    /// @custom:signature   Unresolved_05d23d2e(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_05d23d2e(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x485cc955
    /// @custom:signature   initialize(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function initialize(address arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!(uint64(store_b)), CustomError_1e4fbdf7());
        require(0x01 == (uint64(store_b)), CustomError_1e4fbdf7());
        require(!(!uint64(store_b)), CustomError_1e4fbdf7());
        require(address(this).code.length, CustomError_1e4fbdf7());
        store_b = 0x01 | (uint192(store_b));
        require(!(bytes1(store_b >> 0x40)), CustomError_1e4fbdf7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
        poolRegistrar = (uint96(poolRegistrar)) | (address(arg1));
        require(!(bytes1(store_b >> 0x40)), CustomError_1e4fbdf7());
        return ;
        store_b = uint248(store_b);
        emit Initialized(0x01);
        return ;
        require(!(!uint64(store_b)), CustomError_f92ee8a9());
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable returns (uint256)
    function renounceOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
        return ;
    }
    
    /// @custom:selector    0x367d4e4d
    /// @custom:signature   Unresolved_367d4e4d(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, bool arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, address arg20, uint256 arg21, uint256 arg22, address arg23, address arg24, address arg25, uint256 arg26) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["bool", "uint8", "bytes1", "int8"]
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
    /// @param              arg20 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg24 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg25 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    function Unresolved_367d4e4d(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, bool arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, address arg20, uint256 arg21, uint256 arg22, address arg23, address arg24, address arg25, uint256 arg26) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0360);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg1 - (address(arg1)));
        require(arg2 - (bytes1(arg2)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff1c + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg7 - (address(arg7)));
        require(arg8 - (bytes1(arg8)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe5c + msg.data.length) < 0xe0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg15 - arg15);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdfc) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg20 - (address(arg20)));
        require(arg21 > 0xffffffffffffffff);
        require(arg21 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (arg21 << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg21 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg21 << 0x05)) + 0x1f));
        require((0x20 + (0x04 + arg21)) < ((0x04 + arg21) + (arg21 << 0x06) + 0x20));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require((0x20 + (arg21)) - (address(0x20 + (arg21))));
        require(arg22 - arg22);
        require(arg23 - (address(arg23)));
        require(arg24 - (address(arg24)));
        require(arg25 - (address(arg25)));
        require(arg26 - arg26);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        owner = (address(arg0)) | (uint96(owner));
        emit OwnershipTransferred(address(owner), address(arg0));
        return ;
    }
    
    /// @custom:selector    0x3963f158
    /// @custom:signature   Unresolved_3963f158(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, address arg12, bool arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, address arg18, bool arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, uint256 arg32, address arg33) public payable returns (bool)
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
    /// @param              arg12 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg13 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    /// @param              arg15 ["uint256", "bytes32", "int256"]
    /// @param              arg16 ["uint256", "bytes32", "int256"]
    /// @param              arg17 ["uint256", "bytes32", "int256"]
    /// @param              arg18 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg19 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg20 ["uint256", "bytes32", "int256"]
    /// @param              arg21 ["uint256", "bytes32", "int256"]
    /// @param              arg22 ["uint256", "bytes32", "int256"]
    /// @param              arg23 ["uint256", "bytes32", "int256"]
    /// @param              arg24 ["uint256", "bytes32", "int256"]
    /// @param              arg25 ["uint256", "bytes32", "int256"]
    /// @param              arg26 ["uint256", "bytes32", "int256"]
    /// @param              arg27 ["uint256", "bytes32", "int256"]
    /// @param              arg28 ["uint256", "bytes32", "int256"]
    /// @param              arg29 ["uint256", "bytes32", "int256"]
    /// @param              arg30 ["uint256", "bytes32", "int256"]
    /// @param              arg31 ["uint256", "bytes32", "int256"]
    /// @param              arg32 ["uint256", "bytes32", "int256"]
    /// @param              arg33 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3963f158(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, address arg12, bool arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, address arg18, bool arg19, uint256 arg20, uint256 arg21, uint256 arg22, uint256 arg23, uint256 arg24, uint256 arg25, uint256 arg26, uint256 arg27, uint256 arg28, uint256 arg29, uint256 arg30, uint256 arg31, uint256 arg32, address arg33) public payable returns (bool) {
        require(msg.value);
        require(0xc0 > (0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff3c + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg6 - (address(arg6)));
        require(arg7 - (bytes1(arg7)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe7c + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg12 - (address(arg12)));
        require(arg13 - (bytes1(arg13)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffdbc + msg.data.length) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg18 - (address(arg18)));
        require(arg19 - (bytes1(arg19)));
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffcfc + msg.data.length) < 0xe0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg26 - arg26);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc9c) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg31 > 0xffffffffffffffff);
        require(arg31 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (arg31 << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg31 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg31 << 0x05)) + 0x1f));
        require((0x20 + (0x04 + arg31)) < ((0x04 + arg31) + (arg31 << 0x06) + 0x20));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require((0x20 + (arg31)) - (address(0x20 + (arg31))));
        require(arg33 - (address(arg33)));
        uint256 var_al = address(var_a.length);
        (bool success, bytes memory ret0) = address(0x9d687bb79caa27c7dd72d23cc546c0038bec6247).Unresolved_719d393a(var_al); // delegatecall
        return abi.encodePacked(0, 0, 0, 0, 0, 0);
        if (0xc0 > ret0.length) {
        }
    }
    
    /// @custom:selector    0xabd90846
    /// @custom:signature   registerPool(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function registerPool(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(msg.sender == (address(poolRegistrar))), CustomError_949b30c2());
        require(!(msg.sender == (address(owner))), CustomError_949b30c2());
        require(!(address(arg0)), CustomError_da6a56c3());
        address var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit PoolRegistered(address(arg0), msg.sender);
        return ;
    }
    
    /// @custom:selector    0x431db7f7
    /// @custom:signature   Unresolved_431db7f7(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_431db7f7(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x02a0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require(arg7 > 0xffffffffffffffff);
        require(!(arg7 + 0x23) < msg.data.length);
        require(arg7 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (arg7 << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg7 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg7 << 0x05)) + 0x1f));
        require(((arg7 + (arg7 * 0xc0)) + 0x24) > msg.data.length);
        require((0x24 + arg7) < ((arg7 + (arg7 * 0xc0)) + 0x24));
        require((msg.data.length - (0x24 + arg7)) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        require(msg.data[0x24 + arg7] - (address(msg.data[0x24 + arg7])));
        require(msg.data[(0x24 + arg7) + 0x20] - (bytes1(msg.data[(0x24 + arg7) + 0x20])));
        require((msg.data.length - 0x0124) < 0xe0);
    }
    
    /// @custom:selector    0x20d40ca0
    /// @custom:signature   Unresolved_20d40ca0(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["bool", "uint8", "bytes1", "int8"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_20d40ca0(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x02a0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg0 - (address(arg0)));
        require(arg1 - (bytes1(arg1)));
        require(arg7 > 0xffffffffffffffff);
        require(!(arg7 + 0x23) < msg.data.length);
        require(arg7 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (arg7 << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg7 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg7 << 0x05)) + 0x1f));
        require(((arg7 + (arg7 * 0xc0)) + 0x24) > msg.data.length);
        require((0x24 + arg7) < ((arg7 + (arg7 * 0xc0)) + 0x24));
        require((msg.data.length - (0x24 + arg7)) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        require(msg.data[0x24 + arg7] - (address(msg.data[0x24 + arg7])));
        require(msg.data[(0x24 + arg7) + 0x20] - (bytes1(msg.data[(0x24 + arg7) + 0x20])));
        require((msg.data.length - 0x0124) < 0xe0);
    }
    
    /// @custom:selector    0x7e72c7d7
    /// @custom:signature   deregisterPool(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function deregisterPool(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit PoolDeregistered(address(arg0));
        return ;
    }
    
    /// @custom:selector    0xd3739166
    /// @custom:signature   Unresolved_d3739166(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure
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
    function Unresolved_d3739166(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure {
        require(msg.value);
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
        require((msg.data.length - 0x0184) < 0xe0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg14 - arg14);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0 + (msg.data.length - 0x0184)) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg20 > 0xffffffffffffffff);
        require(arg20 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (arg20 << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg20 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg20 << 0x05)) + 0x1f));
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
        var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xe816b393
    /// @custom:signature   authorizedPools(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function authorizedPools(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x7995aa0c
    /// @custom:signature   Unresolved_7995aa0c(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure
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
    function Unresolved_7995aa0c(address arg0, bool arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, address arg6, bool arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14, uint256 arg15, uint256 arg16, uint256 arg17, uint256 arg18, uint256 arg19, uint256 arg20, address arg21, address arg22, address arg23, address arg24, uint256 arg25) public pure {
        require(msg.value);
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
        require((msg.data.length - 0x0184) < 0xe0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_a = var_a + 0xc0;
        require(arg14 - arg14);
        require((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffa0 + (msg.data.length - 0x0184)) < 0x40);
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
        var_a = var_a + 0x40;
        require(arg20 > 0xffffffffffffffff);
        require(arg20 > 0xffffffffffffffff);
        require(((var_a + (uint248((0x20 + (arg20 << 0x05)) + 0x1f))) < var_a) | ((var_a + (uint248((0x20 + (arg20 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        var_a = var_a + (uint248((0x20 + (arg20 << 0x05)) + 0x1f));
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
        var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x578bd2b2
    /// @custom:signature   Unresolved_578bd2b2(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_578bd2b2(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        poolRegistrar = (address(arg0)) | (uint96(poolRegistrar));
        return ;
    }
    
    /// @custom:selector    0x0ad19894
    /// @custom:signature   Unresolved_0ad19894(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_0ad19894(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(arg1 > 0x0de0b6b3a7640000, "multiplier exceeds WAD");
        address var_a = address(arg0);
        storage_map_a[var_a] = arg1;
        emit Event_2fb5554c(address(arg0), arg1);
    }
}