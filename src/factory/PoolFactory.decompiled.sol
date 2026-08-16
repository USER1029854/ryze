// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : PoolFactory — create() entrypoint, pool/quote-token registry (Ownable2Step)
// Address  : 0xdf97b25a935eb72378e0c2d4dc15955ece612b49  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 11534 bytes runtime, keccak256(runtime)=0x9ca1e73ed66725807ffbfbc119aa7a24b2dcd87cf3d5dee77a117f524581737d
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
    uint256 public constant protocolAddress = 1231715352508938381645095158156834281877359462131;
    uint256 public constant WAD = 1000000000000000000;
    uint256 public constant unresolved_20786fd0 = 486049678990493841129712460387051491230470854177;
    uint256 public constant unresolved_d613cc26 = 274182421753205365104868665526291844452351311214;
    uint256 public constant poolCreator = 1156659394297755231980893406382682043745633244099;
    bytes public constant unresolved_8271017d = 0xBytes([]);
    
    uint256 store_o;
    mapping(bytes32 => bytes32) storage_map_d;
    uint256 public getTreasuryInventoryCount;
    bytes32 store_u;
    uint256 store_r;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_g;
    uint256 public getPoolCount;
    uint256 store_n;
    uint256 store_q;
    mapping(bytes32 => bytes32) storage_map_j;
    uint256 public unresolved_703d13e1;
    mapping(bytes32 => bytes32) storage_map_b;
    address public owner;
    bytes32 store_f;
    uint256 public unresolved_158b88ad;
    uint256 public unresolved_7d7d8dab;
    uint256 store_s;
    uint256 store_t;
    address public pendingOwner;
    uint256 store_p;
    
    error OwnableInvalidOwner(address);
    event OwnershipTransferStarted(address, address);
    event PoolCreatorAdded(address);
    event Event_8860e9f0();
    event PoolCreatorRemoved(address);
    event Event_3074afc8();
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0xa47bd76d
    /// @custom:signature   Unresolved_a47bd76d(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a47bd76d(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!bytes1(storage_map_a[var_a]));
        require(!arg0);
        require(0 < (arg0));
        require(!0 < (arg0));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) - (address((arg0 + 0x20) + ((arg0 + 0x20) + 0))));
        var_a = address((arg0 + 0x20) + ((arg0 + 0x20) + 0));
        require(!bytes1(storage_map_a[var_a]));
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20) > 0xffffffffffffffff);
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) + ((arg0 + 0x20) + ((arg0 + 0x20) + 0) + 0x20) - 0x02);
        return ;
    }
    
    /// @custom:selector    0xd0c3e675
    /// @custom:signature   Unresolved_d0c3e675(address arg0, address arg1) public view returns (address)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d0c3e675(address arg0, address arg1) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(!(address(arg0)) < (address(arg1)));
        require(((var_d + (uint248(((0x40 + (var_d + 0x20)) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248(((0x40 + (var_d + 0x20)) - var_d) + 0x1f))) > 0xffffffffffffffff));
        var_e = keccak256(var_g);
        return address(storage_map_b[var_e]);
    }
    
    /// @custom:selector    0x2ad37089
    /// @custom:signature   Unresolved_2ad37089(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2ad37089(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "FACTORY: Distribution index out of bounds");
        require(!(arg0 < unresolved_703d13e1), "FACTORY: Distribution index out of bounds");
        require(!(arg0 < unresolved_703d13e1), "FACTORY: Distribution index out of bounds");
        var_a = 0x0f;
        return address(storage_map_d[var_a] >> 0);
    }
    
    /// @custom:selector    0xc9f6b527
    /// @custom:signature   removeQuoteToken(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeQuoteToken(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        address var_a = address(arg0);
        require(!(bytes1(storage_map_a[var_a])), "FACTORY: Token not a quote token");
        var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        require(0 < store_f, "FACTORY: Token not a quote token");
        require(!(0 < store_f), "FACTORY: Token not a quote token");
        var_a = 0x05;
        require(address(storage_map_g[var_a] >> 0) == (address(arg0)), "FACTORY: Token not a quote token");
        require((store_f + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > store_f, "FACTORY: Token not a quote token");
        return ;
    }
    
    /// @custom:selector    0x1c3913fc
    /// @custom:signature   Unresolved_1c3913fc(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_1c3913fc(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x3808ee41
    /// @custom:signature   Unresolved_3808ee41(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_3808ee41(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), "FACTORY: Invalid feeder");
        address var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x71da6753
    /// @custom:signature   Unresolved_71da6753(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_71da6753(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x1da730a6
    /// @custom:signature   removePoolCreator(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removePoolCreator(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit PoolCreatorRemoved(address(arg0));
    }
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable returns (uint256)
    function renounceOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        if (address(owner)) {
            address var_a = address(owner);
            storage_map_a[var_a] = uint248(storage_map_a[var_a]);
            pendingOwner = uint96(pendingOwner);
            owner = uint96(owner);
            emit OwnershipTransferred(address(owner), 0);
            return ;
            pendingOwner = uint96(pendingOwner);
            owner = uint96(owner);
            emit OwnershipTransferred(address(owner), 0);
            return ;
        }
    }
    
    /// @custom:selector    0x9a93917c
    /// @custom:signature   getIsPool(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getIsPool(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x9a94775d
    /// @custom:signature   isPoolCreator(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isPoolCreator(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x57581511
    /// @custom:signature   addQuoteToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addQuoteToken(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), "FACTORY: Token already added");
        address var_a = address(arg0);
        require(bytes1(storage_map_a[var_a]), "FACTORY: Token already added");
        var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        require(!(store_f < 0x010000000000000000), "FACTORY: Invalid token");
        store_f = store_f + 0x01;
        require(!(store_f < store_f), "FACTORY: Invalid token");
        var_a = 0x05;
        storage_map_j[var_a] = (address(arg0) << 0) | (uint96(storage_map_j[var_a]));
    }
    
    /// @custom:selector    0xe9b2375b
    /// @custom:signature   Unresolved_e9b2375b(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e9b2375b(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!arg0);
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!(address(0 + (arg0 + 0x20))), "FACTORY: Distribution address already added");
        uint256 var_a = address(0 + (arg0 + 0x20));
        require(bytes1(storage_map_a[var_a]), "FACTORY: Distribution address already added");
        var_a = address(0 + (arg0 + 0x20));
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        require(!(unresolved_703d13e1 < 0x010000000000000000), "FACTORY: Invalid distribution address");
        unresolved_703d13e1 = unresolved_703d13e1 + 0x01;
        require(!(unresolved_703d13e1 < unresolved_703d13e1), "FACTORY: Invalid distribution address");
        return ;
    }
    
    /// @custom:selector    0x9a3a0939
    /// @custom:signature   Unresolved_9a3a0939(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9a3a0939(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < unresolved_703d13e1);
        require(!arg0 < unresolved_703d13e1);
        var_a = 0x0f;
        return address(storage_map_d[var_a] >> 0);
    }
    
    /// @custom:selector    0x5b4426dc
    /// @custom:signature   Unresolved_5b4426dc(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_5b4426dc(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), "FACTORY: Invalid weightBreakingReward");
        address var_a = address(arg0);
        storage_map_a[var_a] = (bytes1(arg1)) | (uint248(storage_map_a[var_a]));
        emit Event_8860e9f0(address(arg0), arg1);
    }
    
    /// @custom:selector    0xc6786f86
    /// @custom:signature   Unresolved_c6786f86(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c6786f86(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xd88ff1f4
    /// @custom:signature   getAllPools() public view returns (bytes memory)
    function getAllPools() public view returns (bytes memory) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        if (0 < getPoolCount) {
            if (((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff)) {
                uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0x8d758520
    /// @custom:signature   Unresolved_8d758520(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8d758520(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x6d86b478
    /// @custom:signature   getQuoteTokens() public view returns (bytes memory)
    function getQuoteTokens() public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (0 < store_f) {
            if (((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) < var_c) | ((var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f))) > 0xffffffffffffffff)) {
                uint248 var_c = var_c + (uint248(((var_c + 0x20) - var_c) + 0x1f));
                return abi.encodePacked(0x20, var_c.length);
            }
        }
    }
    
    /// @custom:selector    0x79ba5097
    /// @custom:signature   acceptOwnership() public payable returns (uint256)
    function acceptOwnership() public payable returns (uint256) {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0);
        require(address(pendingOwner) - msg.sender, CustomError_118cdaa7());
        address var_b = msg.sender;
        if (msg.sender) {
            address var_a = msg.sender;
            storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
            if (address(owner)) {
                var_a = address(owner);
                storage_map_a[var_a] = uint248(storage_map_a[var_a]);
                pendingOwner = uint96(pendingOwner);
                owner = var_b | (uint96(owner));
                emit OwnershipTransferred(address(owner), msg.sender);
                return ;
                pendingOwner = uint96(pendingOwner);
                owner = var_b | (uint96(owner));
                emit OwnershipTransferred(address(owner), msg.sender);
                return ;
            }
        }
    }
    
    /// @custom:selector    0xaf35653f
    /// @custom:signature   Unresolved_af35653f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    function Unresolved_af35653f(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c));
        uint256 var_c = var_c + 0xc0;
        require(arg2 - arg2);
        require((msg.data.length + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff9c) < 0x40, "FACTORY: taker fee too high");
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c), "FACTORY: taker fee too high");
        var_c = var_c + 0x40;
        require(var_l > 0x02c68af0bb140000, "FACTORY: taker fee too high");
        require(var_q > 0x02c68af0bb140000, "FACTORY: intent swap fee too high");
        require(var_s > 0x02c68af0bb140000, "FACTORY: intent taker fee too high");
        require(var_c.length > 0x02c68af0bb140000, "FACTORY: default swap fee too high");
        require(!(!var_t), "FACTORY: invalid SmartShield threshold");
        require(var_u > 0x0de0b6b3a7640000, "FACTORY: invalid SmartShield threshold");
        require(!(!var_t), "FACTORY: invalid min oracle weight");
        require(!(!var_v), "FACTORY: invalid min oracle weight");
        require(!(var_v < 0x06f05b59d3b20000), "FACTORY: invalid min oracle weight");
        store_n = arg0;
        store_o = arg1;
        require(arg2 - arg2);
        store_p = (bytes1(arg2)) | (uint248(store_p));
        store_q = arg3;
        store_r = arg4;
        store_s = arg5;
        store_t = arg6;
        require(arg2 - arg2);
        emit Event_3074afc8(arg0, arg1, arg2, arg3, arg4, arg5, arg6);
        return ;
        require(!(var_v), "FACTORY: invalid min oracle weight");
    }
    
    /// @custom:selector    0xe9d1b19c
    /// @custom:signature   Unresolved_e9d1b19c(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e9d1b19c(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, "FACTORY: Treasury index out of bounds");
        require(!(arg0 < getTreasuryInventoryCount), "FACTORY: Treasury index out of bounds");
        require(!(arg0 < getTreasuryInventoryCount), "FACTORY: Treasury index out of bounds");
        var_a = 0x0b;
        return address(storage_map_d[var_a] >> 0);
    }
    
    /// @custom:selector    0x20a2de27
    /// @custom:signature   Unresolved_20a2de27(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_20a2de27(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xae1d3ed8
    /// @custom:signature   Unresolved_ae1d3ed8(uint256 arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_ae1d3ed8(uint256 arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!arg0);
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!(address(0 + (arg0 + 0x20))), "FACTORY: Treasury already added");
        uint256 var_a = address(0 + (arg0 + 0x20));
        require(bytes1(storage_map_a[var_a]), "FACTORY: Treasury already added");
        var_a = address(0 + (arg0 + 0x20));
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        require(!(getTreasuryInventoryCount < 0x010000000000000000), "FACTORY: Invalid treasury");
        getTreasuryInventoryCount = getTreasuryInventoryCount + 0x01;
        require(!(getTreasuryInventoryCount < getTreasuryInventoryCount), "FACTORY: Invalid treasury");
        return ;
    }
    
    /// @custom:selector    0xf2fde38b
    /// @custom:signature   transferOwnership(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function transferOwnership(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        pendingOwner = (address(arg0)) | (uint96(pendingOwner));
        emit OwnershipTransferStarted(address(owner), address(arg0));
        return ;
    }
    
    /// @custom:selector    0xd141284a
    /// @custom:signature   Unresolved_d141284a(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_d141284a(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return address(storage_map_a[var_a]);
    }
    
    /// @custom:selector    0x3e805f0b
    /// @custom:signature   Unresolved_3e805f0b(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_3e805f0b(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < getTreasuryInventoryCount);
        require(!arg0 < getTreasuryInventoryCount);
        var_a = 0x0b;
        return address(storage_map_d[var_a] >> 0);
    }
    
    /// @custom:selector    0xe27e8482
    /// @custom:signature   Unresolved_e27e8482(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e27e8482(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        address var_a = address(arg0);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        return ;
    }
    
    /// @custom:selector    0x5b16ebb7
    /// @custom:signature   isPool(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isPool(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x5c24cf50
    /// @custom:signature   Unresolved_5c24cf50(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5c24cf50(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xc8c2c29a
    /// @custom:signature   isQuoteToken(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isQuoteToken(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0xac4afa38
    /// @custom:signature   pools(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function pools(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < getPoolCount);
        require(!arg0 < getPoolCount);
        return address(store_u >> 0);
    }
    
    /// @custom:selector    0x8c2d741c
    /// @custom:signature   addPoolCreator(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function addPoolCreator(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_1e4fbdf7());
        address var_a = address(arg0);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit PoolCreatorAdded(address(arg0));
        return ;
    }
    
    /// @custom:selector    0x70f2f216
    /// @custom:signature   Unresolved_70f2f216(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_70f2f216(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_c = var_c + (uint248((0x20 + (arg0 + 0x1f)) + 0x1f));
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg1 + 0x1f)) + 0x1f))) > 0xffffffffffffffff));
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(!(arg3 + 0x23) < msg.data.length);
        require(arg3 > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0x2c9115c7
    /// @custom:signature   quoteTokens(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function quoteTokens(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_f);
        require(!arg0 < store_f);
        var_a = 0x05;
        return address(storage_map_d[var_a] >> 0);
    }
    
    /// @custom:selector    0xd5ed6e95
    /// @custom:signature   authorizedFeeders(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function authorizedFeeders(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
}