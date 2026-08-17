// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : MultiHopRouter (OLD, deauthorized 2026-07-22)
// Address  : 0xCA8A097f627ef41Be12EbF7433F5B6b8A114D77b  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 23649 bytes runtime, keccak256(runtime)=0x2c22bd12da660af7d37389300a0d1324f30fb678e92e4a69b1cd68b800577ff2
// Tool     : heimdall-rs v0.9.2  `decompile --include-sol`
// Note     : isAuthorizedRouter=false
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
    uint256 public constant factory = 1276487891226891519983165772962647837967973952329;
    
    address public oracle;
    bool public maxHops;
    bool public unresolved_736f41a2;
    bytes32 store_c;
    uint256 public unresolved_10b7f7b8;
    uint256 public unresolved_d44c1563;
    bytes32 store_h;
    mapping(bytes32 => bytes32) storage_map_e;
    bytes32 store_i;
    address public feeCollector;
    
    error OwnableInvalidOwner(address);
    event Event_43fdbb26();
    event FeeCollectorUpdated(address, address);
    event Event_5e0de829();
    event Event_9430ee93();
    event Event_c2bf1fe9();
    event Event_39d9adb3();
    event OracleUpdated(address, address);
    event Event_b878223b();
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x3d1cddc3
    /// @custom:signature   Unresolved_3d1cddc3(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_3d1cddc3(uint256 arg0, address arg1, address arg2, uint256 arg3, uint256 arg4, uint256 arg5) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x80, CustomError_60907fd1());
        require(msg.sender == address(this), CustomError_60907fd1());
        require(!(msg.sender == address(this)), CustomError_60907fd1());
        require((arg0 + (arg0) + 0xe0) < block.timestamp);
        require((arg0 + (arg0) + 0x20) - (address(arg0 + (arg0) + 0x20)));
        require(address(arg0 + (arg0) + 0x20));
        require(!address(arg0 + (arg0) + 0x20));
        require(!(arg0 + (arg0)) + 0x60);
        require(arg0 + (arg0) + (arg0 + (arg0) + 0xa0) > 0xffffffffffffffff);
        require(arg0 + (arg0) + (arg0 + (arg0) + 0xa0));
        require(arg0 + (arg0) + (arg0 + (arg0) + 0xa0) > 0xffffffffffffffff);
        require(bytes1(maxHops >> 0xa0) < (arg0 + (arg0) + (arg0 + (arg0) + 0xa0)), CustomError_20db8267());
        require((arg0 + (arg0) + 0x20) - (address(arg0 + (arg0) + 0x20)));
        require((arg0 + (arg0) + 0x40) - (address(arg0 + (arg0) + 0x40)));
        require(address(arg0 + (arg0) + 0x40) == (address(arg0 + (arg0) + 0x20)), CustomError_20db8267());
        require(!(arg0 + (arg0) + (arg0 + (arg0) + 0xa0)), CustomError_20db8267());
        require(!(bytes1(oracle)), CustomError_60907fd1());
    }
    
    /// @custom:selector    0xe3c4cab4
    /// @custom:signature   Unresolved_e3c4cab4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    function Unresolved_e3c4cab4(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x0120, CustomError_3ee5aeb5());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(unresolved_736f41a2));
        address var_a = msg.sender;
        require(!bytes1(storage_map_e[var_a]));
        require(arg0 - (address(arg0)));
        require(address(arg0));
        require(!address(arg0));
        require(arg0 + 0x40);
        require(!(arg0) + 0x60);
        require((arg0 + 0xa0) < block.timestamp);
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(!(arg0) + (arg0 + 0x80));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(bytes1(maxHops >> 0xa0) < (arg0 + (arg0 + 0x80)), CustomError_20db8267());
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(address(arg0 + 0x20) == (address(arg0)));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_d = var_d + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f));
        require((0x20 + ((0x04 + arg0) + (arg0 + 0x80))) < ((0x20 + ((0x04 + arg0) + (arg0 + 0x80))) + (arg0 + (arg0 + 0x80) * 0x60)));
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        var_d = var_d + 0x60;
        require((0x20 + (arg0 + (arg0 + 0x80))) - (address(0x20 + (arg0 + (arg0 + 0x80)))));
        require(!var_d.length, CustomError_20db8267());
        require(!var_d.length, CustomError_20db8267());
        require(address(arg0) - (address(var_f)), CustomError_20db8267());
        require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_d.length, CustomError_20db8267());
        require(!((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < var_d.length), CustomError_20db8267());
        require(address(arg0 + 0x20) - (address(var_g)), CustomError_20db8267());
        require(0 > 0x01, CustomError_20db8267());
    }
    
    /// @custom:selector    0x5eeed917
    /// @custom:signature   Unresolved_5eeed917(address arg0, address arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5eeed917(address arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_e[var_a] = (address(arg1)) | (uint96(storage_map_e[var_a]));
        emit Event_39d9adb3(address(arg0), address(arg1));
    }
    
    /// @custom:selector    0x1541105d
    /// @custom:signature   Unresolved_1541105d(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1541105d(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x9e74bc3d
    /// @custom:signature   Unresolved_9e74bc3d(address arg0) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_9e74bc3d(address arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return address(storage_map_e[var_a]);
    }
    
    /// @custom:selector    0xc8e3860b
    /// @custom:signature   Unresolved_c8e3860b(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c8e3860b(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_60907fd1());
        address var_a = address(arg0);
        storage_map_e[var_a] = (bytes1(arg1)) | (uint248(storage_map_e[var_a]));
        emit Event_5e0de829(address(arg0), arg1);
    }
    
    /// @custom:selector    0x5993f716
    /// @custom:signature   swapNonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function swapNonces(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x70fb0430
    /// @custom:signature   joinNonces(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function joinNonces(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x8b4a6f23
    /// @custom:signature   setMaxHops(uint8 arg0) public payable
    /// @param              arg0 ["bool", "uint8", "bytes1", "int8"]
    function setMaxHops(uint8 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (bytes1(arg0)));
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(!(bytes1(arg0)), CustomError_6301f0c0());
        maxHops = (uint248(maxHops)) | (bytes1(arg0 << 0xa0));
        emit Event_9430ee93(bytes1(maxHops >> 0xa0), bytes1(arg0));
    }
    
    /// @custom:selector    0x919f1801
    /// @custom:signature   Unresolved_919f1801(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_919f1801(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        var_b = 0x08;
        require(!(bytes1(storage_map_e[var_a])), CustomError_7a7e96df());
        require(!(arg0), CustomError_7a7e96df());
        require(unresolved_d44c1563 < (arg0), CustomError_7a7e96df());
        var_a = 0x7a7e96df00000000000000000000000000000000000000000000000000000000;
        require(!address(oracle >> 0x08));
        var_d = 0x40;
        require(0 < (arg1));
        require((arg1 + 0x20) + (arg1 + 0x20) > 0xffffffffffffffff);
        require(0 < (arg2));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(((arg2 + 0x20) + 0x60) - (bytes1((arg2 + 0x20) + 0x60)));
        (bool success, bytes memory ret0) = address(oracle >> 0x08).{ value: msg.value }Unresolved_b5db2d78(var_d); // call
        require(0 < var_a);
        require(!0 < var_a);
        require(!0 < var_a);
        uint256 var_d = address(var_b.length);
        (bool success, bytes memory ret0) = address(oracle >> 0x08).Unresolved_9efd6f72(var_d); // staticcall
        if (((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff)) {
            require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        }
        oracle = (uint248(oracle)) | 0x01;
        require(0 < (arg0));
        require(!0 < (arg0));
    }
    
    /// @custom:selector    0x83026f21
    /// @custom:signature   Unresolved_83026f21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_83026f21(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        var_b = 0x08;
        require(!(bytes1(storage_map_e[var_a])), CustomError_7a7e96df());
        require(!(arg0), CustomError_7a7e96df());
        require(unresolved_d44c1563 < (arg0), CustomError_7a7e96df());
        var_a = 0x7a7e96df00000000000000000000000000000000000000000000000000000000;
        require(!address(oracle >> 0x08));
        var_d = 0x40;
        require(0 < (arg1));
        require((arg1 + 0x20) + (arg1 + 0x20) > 0xffffffffffffffff);
        require(0 < (arg2));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(((arg2 + 0x20) + 0x60) - (bytes1((arg2 + 0x20) + 0x60)));
        (bool success, bytes memory ret0) = address(oracle >> 0x08).{ value: msg.value }Unresolved_b5db2d78(var_d); // call
        require(0 < var_a);
        require(!0 < var_a);
        require(!0 < var_a);
        uint256 var_d = address(var_b.length);
        (bool success, bytes memory ret0) = address(oracle >> 0x08).Unresolved_9efd6f72(var_d); // staticcall
        if (((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff)) {
            require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        }
        oracle = (uint248(oracle)) | 0x01;
        require(0 < (arg0));
        require(!0 < (arg0));
    }
    
    /// @custom:selector    0x84b0196e
    /// @custom:signature   eip712Domain() public view returns (uint256)
    function eip712Domain() public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(0x4d756c7469486f70526f7574657200000000000000000000000000000000000e == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_h)), CustomError_b3512b0c());
        require(bytes1(store_h) == ((store_h >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_h)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_h)), CustomError_b3512b0c());
        require(0 < (store_h >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff), CustomError_b3512b0c());
        uint248 var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(0x3100000000000000000000000000000000000000000000000000000000000001 == 0xff, CustomError_b3512b0c());
        require(!(bytes1(store_i)), CustomError_b3512b0c());
        require(bytes1(store_i) == ((store_i >> 0x01) < 0x20), CustomError_b3512b0c());
        require(!(bytes1(store_i)), CustomError_b3512b0c());
        require(0x01 == (bytes1(store_i)), CustomError_b3512b0c());
        require(0 < (store_i >> 0x01), CustomError_b3512b0c());
        require(((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f))) > 0xffffffffffffffff), CustomError_b3512b0c());
        var_d = var_d + (uint248((((var_d + 0) + 0x20) - var_d) + 0x1f));
        require(((var_d + 0x20) < var_d) | ((var_d + 0x20) > 0xffffffffffffffff), CustomError_b3512b0c());
        var_d = var_d + 0x20;
        return abi.encodePacked(0x0f00000000000000000000000000000000000000000000000000000000000000, 0xe0, (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) - var_d, block.chainid, address(this), 0, (uint248(0x1f + var_d.length) + (uint248(0x1f + var_d.length) + (var_d + 0xe0) + 0x20) + 0x20) - var_d, var_d.length, var_d.length, var_d.length);
        require(0x01 > 0x1f, CustomError_b3512b0c());
        require(((var_d + 0x40) < var_d) | ((var_d + 0x40) > 0xffffffffffffffff), CustomError_b3512b0c());
        require(0x0e > 0x1f, CustomError_b3512b0c());
    }
    
    /// @custom:selector    0xa42dce80
    /// @custom:signature   setFeeCollector(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setFeeCollector(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_bb0bac99());
        feeCollector = (address(arg0)) | (uint96(feeCollector));
        emit FeeCollectorUpdated(address(feeCollector), address(arg0));
    }
    
    /// @custom:selector    0x61c2145a
    /// @custom:signature   Unresolved_61c2145a(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_61c2145a(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x80, CustomError_60907fd1());
        require(msg.sender == address(this), CustomError_60907fd1());
        require(!(msg.sender == address(this)), CustomError_60907fd1());
        require((arg0 + (arg0) + 0xa0) < block.timestamp);
        require(!(arg0 + (arg0)) + 0x40);
        require((arg0 + (arg0) + 0x80) - (address(arg0 + (arg0) + 0x80)));
        require(!address(arg0 + (arg0) + 0x80));
        require(arg0 + (arg0) - (address(arg0 + (arg0))));
        uint256 var_a = address(arg0 + (arg0));
        require((arg0 + (arg0) + 0xc0) - storage_map_e[var_a], CustomError_756688fe());
        require(arg0 + (arg0) + (arg0 + (arg0) + 0x60) > 0xffffffffffffffff);
        require(arg0 + (arg0) + (arg0 + (arg0) + 0x60) > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(((var_e + (uint248(((var_e + 0x20) + (arg0 + (arg0) + (arg0 + (arg0) + 0x60) << 0x05) - var_e) + 0x1f))) < var_e) | ((var_e + (uint248(((var_e + 0x20) + (arg0 + (arg0) + (arg0 + (arg0) + 0x60) << 0x05) - var_e) + 0x1f))) > 0xffffffffffffffff));
        require(arg0 + (arg0) - (address(arg0 + (arg0))));
        require((arg0 + (arg0) + 0x20) - (address(arg0 + (arg0) + 0x20)));
        require((arg0 + (arg0) + 0x80) - (address(arg0 + (arg0) + 0x80)));
        require(!(bytes1(oracle)), CustomError_60907fd1());
    }
    
    /// @custom:selector    0x1f0f4037
    /// @custom:signature   Unresolved_1f0f4037(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1f0f4037(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_e[var_a]));
    }
    
    /// @custom:selector    0xba53bc31
    /// @custom:signature   Unresolved_ba53bc31(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_ba53bc31(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(!arg0, CustomError_5f812cf9());
        unresolved_d44c1563 = arg0;
        emit Event_c2bf1fe9(unresolved_d44c1563, arg0);
    }
    
    /// @custom:selector    0x90bf91db
    /// @custom:signature   Unresolved_90bf91db(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_90bf91db(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_e[var_a];
    }
    
    /// @custom:selector    0x806da666
    /// @custom:signature   Unresolved_806da666(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_806da666(uint256 arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x0120, CustomError_3ee5aeb5());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(bytes1(unresolved_736f41a2));
        address var_a = msg.sender;
        var_b = 0x08;
        require(!bytes1(storage_map_e[var_a]));
        require(arg0 - (address(arg0)));
        require(address(arg0));
        require(!address(arg0));
        require(!(arg0) + 0x40);
        require((arg0 + 0xa0) < block.timestamp);
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(!(arg0) + (arg0 + 0x80));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(bytes1(maxHops >> 0xa0) < (arg0 + (arg0 + 0x80)), CustomError_20db8267());
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(address(arg0 + 0x20) == (address(arg0)));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(arg0 - (address(arg0)));
        require((arg0 + 0x20) - (address(arg0 + 0x20)));
        require(arg0 + (arg0 + 0x80) > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_d = var_d + (uint248((0x20 + (arg0 + (arg0 + 0x80) << 0x05)) + 0x1f));
        require((0x20 + ((0x04 + arg0) + (arg0 + 0x80))) < ((0x20 + ((0x04 + arg0) + (arg0 + 0x80))) + (arg0 + (arg0 + 0x80) * 0x60)));
        require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff));
        var_d = var_d + 0x60;
        require((0x20 + (arg0 + (arg0 + 0x80))) - (address(0x20 + (arg0 + (arg0 + 0x80)))));
        require(!var_d.length);
        require(!var_d.length);
        require(address(arg0) - (address(var_f)));
        require((var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > var_d.length);
        require(!(var_d.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < var_d.length);
        require(address(arg0 + 0x20) - (address(var_g)));
        require(0 > 0x01);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(arg0 + (arg0 + 0xe0) > 0xffffffffffffffff);
        require(arg0 + (arg0 + 0x0100) > 0xffffffffffffffff);
        require(!address(oracle >> 0x08));
        var_i = 0x40;
        require(0 < (arg0 + (arg0 + 0xe0)));
        require((0x20 + (arg0 + (arg0 + 0xe0))) + (0x20 + (arg0 + (arg0 + 0xe0))) > 0xffffffffffffffff);
        require(0 < (arg0 + (arg0 + 0x0100)));
        (bool success, bytes memory ret0) = address(oracle >> 0x08).{ value: msg.value }Unresolved_b5db2d78(var_i); // call
        require(0 < var_a);
        require(!0 < var_a);
        require(!0 < var_a);
        uint256 var_i = address(var_b.length);
        (bool success, bytes memory ret0) = address(oracle >> 0x08).Unresolved_9efd6f72(var_i); // staticcall
        if (((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff)) {
            require(((var_d + 0x60) < var_d) | ((var_d + 0x60) > 0xffffffffffffffff), CustomError_9589a27d());
        }
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        maxHops = (address(arg0)) | (uint96(maxHops));
        emit OwnershipTransferred(address(maxHops), address(arg0));
    }
    
    /// @custom:selector    0xe428d25c
    /// @custom:signature   Unresolved_e428d25c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_e428d25c(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable {
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        var_b = 0x08;
        require(!(bytes1(storage_map_e[var_a])), CustomError_7a7e96df());
        require(!(arg0), CustomError_7a7e96df());
        require(unresolved_d44c1563 < (arg0), CustomError_7a7e96df());
        var_a = 0x7a7e96df00000000000000000000000000000000000000000000000000000000;
        require(!address(oracle >> 0x08));
        var_d = 0x40;
        require(0 < (arg1));
        require((arg1 + 0x20) + (arg1 + 0x20) > 0xffffffffffffffff);
        require(0 < (arg2));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(((arg2 + 0x20) + 0x60) - (bytes1((arg2 + 0x20) + 0x60)));
        (bool success, bytes memory ret0) = address(oracle >> 0x08).{ value: msg.value }Unresolved_b5db2d78(var_d); // call
        require(0 < var_a);
        require(!0 < var_a);
        require(!0 < var_a);
        uint256 var_d = address(var_b.length);
        (bool success, bytes memory ret0) = address(oracle >> 0x08).Unresolved_9efd6f72(var_d); // staticcall
        if (((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff)) {
            require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff));
        }
        oracle = (uint248(oracle)) | 0x01;
        require(0 < (arg0));
        require(!0 < (arg0));
    }
    
    /// @custom:selector    0x8aaf2a21
    /// @custom:signature   setIntentFee(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function setIntentFee(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        unresolved_10b7f7b8 = arg0;
        emit Event_b878223b(unresolved_10b7f7b8, arg0);
    }
    
    /// @custom:selector    0x7adbf973
    /// @custom:signature   setOracle(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setOracle(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_9589a27d());
        oracle = (address(arg0 << 0x08)) | (uint96(oracle));
        emit OracleUpdated(address(oracle >> 0x08), address(arg0));
    }
    
    /// @custom:selector    0x65fcc13b
    /// @custom:signature   Unresolved_65fcc13b(uint256 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_65fcc13b(uint256 arg0, address arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0  > 0xffffffffffffffff);
        require(((arg0 + (arg0  * 0x60)) + 0x24) > msg.data.length);
        require(arg0 );
        require(arg0  > (bytes1(maxHops >> 0xa0)));
        return 0;
        require(0 < (arg0 ));
        require(!0 < (arg0 ));
        require((msg.data.length - (0 + (arg0 + 0x24))) < 0x60);
        require(((var_b + 0x60) < var_b) | ((var_b + 0x60) > 0xffffffffffffffff));
        require(msg.data[0 + (arg0 + 0x24)] - (address(msg.data[0 + (arg0 + 0x24)])));
        return 0x01;
        require(!arg0 );
        return 0;
    }
    
    /// @custom:selector    0x93bc1937
    /// @custom:signature   Unresolved_93bc1937(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["bool", "uint8", "bytes1", "int8"]
    function Unresolved_93bc1937(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, bool arg4) public payable {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(!(arg0 + 0x23) < msg.data.length);
        require(arg0  > 0xffffffffffffffff);
        require(((arg0 + (arg0  * 0x0160)) + 0x24) > msg.data.length);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        var_b = 0x08;
        require(!(bytes1(storage_map_e[var_a])), CustomError_7a7e96df());
        require(!(arg0 ), CustomError_7a7e96df());
        require(unresolved_d44c1563 < (arg0 ), CustomError_7a7e96df());
        var_a = 0x7a7e96df00000000000000000000000000000000000000000000000000000000;
        require(!address(oracle >> 0x08));
        var_d = 0x40;
        require(0 < (arg1));
        require((arg1 + 0x20) + (arg1 + 0x20) > 0xffffffffffffffff);
        require(0 < (arg2));
        require((arg2 + 0x20) - (address(arg2 + 0x20)));
        require(((arg2 + 0x20) + 0x60) - (bytes1((arg2 + 0x20) + 0x60)));
        (bool success, bytes memory ret0) = address(oracle >> 0x08).{ value: msg.value }Unresolved_b5db2d78(var_d); // call
        require(0 < var_a);
        require(!0 < var_a);
        require(!0 < var_a);
        uint256 var_d = address(var_b.length);
        (bool success, bytes memory ret0) = address(oracle >> 0x08).Unresolved_9efd6f72(var_d); // staticcall
        if (((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff)) {
            if (0x20 > ret0.length) {
            }
            oracle = (uint248(oracle)) | 0x01;
            require(((var_g + 0x60) < var_g) | ((var_g + 0x60) > 0xffffffffffffffff), CustomError_9589a27d());
        }
    }
    
    /// @custom:selector    0xbfdad62e
    /// @custom:signature   Unresolved_bfdad62e(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_bfdad62e(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        unresolved_736f41a2 = (bytes1(arg0)) | (uint248(unresolved_736f41a2));
        emit Event_43fdbb26(arg0);
    }
    
    /// @custom:selector    0x3af2dc3e
    /// @custom:signature   Unresolved_3af2dc3e(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_3af2dc3e(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + (msg.data.length - arg0)) < 0x80, CustomError_60907fd1());
        require(msg.sender == address(this), CustomError_60907fd1());
        require(!(msg.sender == address(this)), CustomError_60907fd1());
        require((arg0 + (arg0) + 0xc0) < block.timestamp);
        require(arg0 + (arg0) + (arg0 + (arg0) + 0x40) > 0xffffffffffffffff);
        require(!(arg0 + (arg0) + (arg0 + (arg0) + 0x40)), CustomError_20db8267());
        require(!(bytes1(oracle)), CustomError_60907fd1());
    }
    
    /// @custom:selector    0xf155123d
    /// @custom:signature   Unresolved_f155123d(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    function Unresolved_f155123d(address arg0, address arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0160, CustomError_60907fd1());
        require(msg.sender == address(this), CustomError_60907fd1());
        require(!(msg.sender == address(this)), CustomError_60907fd1());
        require(arg6 < block.timestamp);
        require(arg2 - (address(arg2)));
        require(!address(arg2));
        require(!arg3);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(arg7 - storage_map_e[var_a], CustomError_756688fe());
        require(!(bytes1(oracle)), CustomError_60907fd1());
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(maxHops)), CustomError_118cdaa7());
        maxHops = uint96(maxHops);
        emit OwnershipTransferred(address(maxHops), 0);
    }
}