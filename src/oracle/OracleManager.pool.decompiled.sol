// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : OracleManager (pool slot20) — AMM weight/bound config, AccessControl, emergencyPaused
// Address  : 0xf3E9deFa5Be4014bDc1E9FEa5BcaCabcb74E5b6A  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 17340 bytes runtime, keccak256(runtime)=0x618b57906ac98567ae1b6d5a681e21cff7543959c7e43c250ad2e5d8c1228824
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
    uint256 public constant EMERGENCY_ROLE = 86454020412794947665988797495016207971640465695088054572299949266808367434534;
    uint256 public constant CONFIG_ROLE = 59188225887286892209351334377255053218244501363609748534562253846271041614069;
    uint256 public constant unresolved_f1443da0 = 1000000000000000000;
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    uint256 public constant unresolved_cd882ace = 1000000000000000000;
    uint256 public constant unresolved_28ab2c9b = 500000000000000000;
    bytes public constant config = 0xBytes([]);
    uint256 public constant unresolved_2845c16a = 0;
    
    uint256 public unresolved_f8294c5d;
    bytes32 store_u;
    uint256 public unresolved_44f196b9;
    bytes32 store_aa;
    bytes32 store_n;
    bool public emergencyPaused;
    uint256 public unresolved_e1b9b1c4;
    bytes32 store_e;
    bytes32 store_ae;
    bytes32 store_f;
    uint256 public unresolved_38a80447;
    uint256 public unresolved_e065d193;
    uint256 public unresolved_1ec473db;
    bytes32 store_s;
    bytes32 store_i;
    uint256 public unresolved_94444b48;
    bytes32 store_p;
    bytes32 store_d;
    bytes32 store_ac;
    uint256 public unresolved_2ee384cb;
    bytes32 store_z;
    mapping(bytes32 => bytes32) storage_map_a;
    uint256 public unresolved_07fe30a6;
    bytes32 store_q;
    mapping(bytes32 => bytes32) storage_map_r;
    uint256 public unresolved_b0459ca2;
    bytes32 store_y;
    bytes32 store_x;
    bytes32 store_t;
    address public unresolved_15a27c99;
    bytes32 store_o;
    
    event Event_17b53442();
    event RoleRevoked(bytes32, address, address);
    error CustomError_00000000();
    event Event_0ea7ceaa();
    event RoleGranted(bytes32, address, address);
    event EmergencyPauseToggled(bool);
    
    /// @custom:selector    0x04f171e9
    /// @custom:signature   Unresolved_04f171e9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_04f171e9(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public pure {
        require(msg.value);
        if ((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80) {
            require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
            require(!arg0 > arg2);
            require((arg0 - arg2) > arg0);
        }
    }
    
    /// @custom:selector    0x4479091d
    /// @custom:signature   Unresolved_4479091d(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_4479091d(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(!((arg0 + 0x23) < msg.data.length), CustomError_4cb3183d());
        require(arg0  > 0xffffffffffffffff, CustomError_4cb3183d());
        require(((var_c + (uint248((0x20 + (arg0  + 0x1f)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0  + 0x1f)) + 0x1f))) > 0xffffffffffffffff), CustomError_4cb3183d());
        uint256 var_c = var_c + (uint248((0x20 + (arg0  + 0x1f)) + 0x1f));
        require(((arg0 + (arg0 )) + 0x24) > msg.data.length, CustomError_4cb3183d());
        var_e = msg.data[36:36];
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        if (keccak256(var_e) - 0xde59327a0115e90ec15e40657b6e1f242568813b4c3b309f2b1f3b6f3e945115) {
            unresolved_e1b9b1c4 = arg1;
            if (((var_c + 0x03a0) > 0xffffffffffffffff) | ((var_c + 0x03a0) < var_c)) {
                var_c = var_c + 0x03a0;
                require(keccak256(var_e) - 0xde59327a0115e90ec15e40657b6e1f242568813b4c3b309f2b1f3b6f3e945115, CustomError_be830de2());
                require(((var_c + 0x03a0) > 0xffffffffffffffff) | ((var_c + 0x03a0) < var_c), CustomError_be830de2());
                var_c = var_c + 0x0100;
                require(((var_c + 0x0100) < var_c) | ((var_c + 0x0100) > 0xffffffffffffffff), CustomError_be830de2());
            }
        }
        require(keccak256(var_e) - 0x705989bf33ab09a19fe2964deed6c67df68363b75ce22739c6dca31d48a06dfd, CustomError_be830de2());
        unresolved_38a80447 = arg1;
        require(((var_c + 0x03a0) > 0xffffffffffffffff) | ((var_c + 0x03a0) < var_c), CustomError_be830de2());
        require(keccak256(var_e) - 0xa0083b5c1d5bc6b57461b67eeb0ecd87755ab06d472ad692286d38a9dbc6f6bc, CustomError_be830de2());
        unresolved_e065d193 = arg1;
        require(((var_c + 0x03a0) > 0xffffffffffffffff) | ((var_c + 0x03a0) < var_c), CustomError_be830de2());
        require(keccak256(var_e) - 0x20d72789d619739294840f93aac6bd8473611427f3d1ef114b852287b300bfdc, CustomError_be830de2());
        unresolved_b0459ca2 = arg1;
        require(((var_c + 0x03a0) > 0xffffffffffffffff) | ((var_c + 0x03a0) < var_c), CustomError_be830de2());
        require(keccak256(var_e) - 0x1437e48dc51f200ca2b8c41636af032a10099623feba04b4631b4fcb74f1e56a, CustomError_be830de2());
        require(keccak256(var_e) - 0x07b431ca2ecc638255a34c0021f22f98d1974f30e4d8ace2a6a85d07ba225d15, CustomError_be830de2());
        require(keccak256(var_e) - 0x681bf4407e39c21afff7f6846adc4a7800ff39f63a0ca8a79fe9986db21b0449, CustomError_be830de2());
        require(0x7b63a73a00a53848f6784cef9a6b5e62dcc2bb61cff376b406a4c069c4e8a5bc - (keccak256(var_e)), CustomError_be830de2());
    }
    
    /// @custom:selector    0xbcf44cab
    /// @custom:signature   Unresolved_bcf44cab(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bcf44cab(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        require(!storage_map_a[var_a]);
        require(0 < storage_map_a[var_a]);
        var_a = 0;
        require(arg1 < (address(storage_map_a[var_a])));
        var_a = 0;
        return abi.encodePacked(storage_map_a[var_a] >> 0x80, address(storage_map_r[var_a]));
        var_a = address(arg0);
        require((storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > storage_map_a[var_a]);
        var_a = storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        var_a = storage_map_a[var_a] + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff;
        return abi.encodePacked(storage_map_a[var_a] >> 0x80, address(storage_map_r[var_a]));
        return abi.encodePacked(0x0de0b6b3a7640000, 0);
    }
    
    /// @custom:selector    0x16eacf2b
    /// @custom:signature   Unresolved_16eacf2b(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_16eacf2b(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg2 < 0x02);
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!arg0, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!arg0, CustomError_834a8afe());
        require(arg1 > store_i, CustomError_834a8afe());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg1 > store_i, CustomError_834a8afe());
        require(!(arg1 > unresolved_2ee384cb), CustomError_4cb3183d());
        require((arg1 - unresolved_2ee384cb) > arg1, CustomError_4cb3183d());
        require(!0, CustomError_4cb3183d());
        require(!(0 < 0x0de0b6b3a7640000), CustomError_4cb3183d());
        require(!0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        if (store_s < 0x02) {
            require(bytes1(store_s) < 0x02, CustomError_36d32ef0());
            require(arg0 > store_q, CustomError_36d32ef0());
            require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
            require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        }
        require(!(arg0 > store_t), CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(arg0 < (store_u)), CustomError_36d32ef0());
        require(arg0 < 0x0de0b6b3a7640000, CustomError_36d32ef0());
        if (!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000) {
            require(!((0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_834a8afe());
            require(!((((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d)), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require(!0, CustomError_834a8afe());
        }
    }
    
    /// @custom:selector    0x808dc47e
    /// @custom:signature   Unresolved_808dc47e(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_808dc47e(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_834a8afe());
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_834a8afe());
        require(arg0, CustomError_834a8afe());
        require(!(arg0 < arg1), CustomError_834a8afe());
        unresolved_94444b48 = arg0;
        unresolved_07fe30a6 = arg1;
        emit Event_17b53442(arg0, arg1);
    }
    
    /// @custom:selector    0xaab3d0d5
    /// @custom:signature   Unresolved_aab3d0d5(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_aab3d0d5(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_834a8afe());
        require(arg0 - (arg1), CustomError_834a8afe());
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        var_a = address(0 + (arg0 + 0x20));
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) - storage_map_a[var_a], CustomError_834a8afe());
        require(0 < storage_map_a[var_a]);
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        require(!(0 < ((arg1 + 0x20) + ((arg1 + 0x20) + 0))), CustomError_834a8afe());
        require(!((0 + (0x20 + ((arg1 + 0x20) + ((arg1 + 0x20) + 0)))) < 0x0de0b6b3a7640000), CustomError_834a8afe());
    }
    
    /// @custom:selector    0x2a7ea33b
    /// @custom:signature   Unresolved_2a7ea33b(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2a7ea33b(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        require(!(arg0 < store_d), CustomError_63a05778());
        require((store_d - arg0) > store_d, CustomError_63a05778());
        require(!(store_d - arg0), CustomError_63a05778());
        require(((arg0 * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * 0x0de0b6b3a7640000) == (((arg0 * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * 0x0de0b6b3a7640000)), CustomError_63a05778());
        require(!(((arg0 * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) - (arg0 * 0x0de0b6b3a7640000) - (((arg0 * 0x0de0b6b3a7640000) % 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < (arg0 * 0x0de0b6b3a7640000)) < (store_d - arg0)), CustomError_63a05778());
        require(!(store_d - arg0), CustomError_36d32ef0());
        require((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) > store_e, CustomError_36d32ef0());
        return unresolved_38a80447;
        require(!store_x, CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)), CustomError_36d32ef0());
        require(store_x == 0x0de0b6b3a7640000, CustomError_36d32ef0());
        require(!((((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * store_y) / ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) == store_y) | (!(arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * store_y), CustomError_36d32ef0());
        require((((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * store_y) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * store_y), CustomError_36d32ef0());
        require(!(0 > unresolved_38a80447), CustomError_36d32ef0());
        return unresolved_38a80447;
        return 0;
        require(store_x == 0x1bc16d674ec80000, CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) / ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) == ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) | (!(arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require(((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require((((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x0de0b6b3a7640000) > ((((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x0de0b6b3a7640000) + 0x01), CustomError_36d32ef0());
        require(store_x == 0x29a2241af62c0000, CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) / ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) == ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) | (!(arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require(((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0))), CustomError_36d32ef0());
        require((((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x0de0b6b3a7640000) > ((((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) * ((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) / 0x0de0b6b3a7640000) + 0x01), CustomError_36d32ef0());
        require(!(!(arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)), CustomError_36d32ef0());
        require((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) == 0x0de0b6b3a7640000, CustomError_36d32ef0());
        require(store_x, CustomError_36d32ef0());
        require(store_x == 0x0de0b6b3a7640000, CustomError_36d32ef0());
        require(!((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) > 0x0de0b6b3a7640000), CustomError_36d32ef0());
        require((arg0 * 0x0de0b6b3a7640000) / (store_d - arg0) < 0x0de0b6b3a7640000, CustomError_36d32ef0());
        if (!(arg0 * 0x0de0b6b3a7640000) / (store_d - arg0)) {
            require(!(arg0 * 0x0de0b6b3a7640000) / (store_d - arg0));
        }
        return unresolved_38a80447;
        return unresolved_38a80447;
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_r[var_a];
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        require(bytes1(storage_map_a[var_a]), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_a[var_a] = 0x01 | (uint248(storage_map_a[var_a]));
        emit RoleGranted(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x01ffc9a7
    /// @custom:signature   supportsInterface(bytes4 arg0) public pure returns (bool)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function supportsInterface(bytes4 arg0) public pure returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        require(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!(uint32(arg0)) == 0x7965db0b00000000000000000000000000000000000000000000000000000000);
        return !(!0x01ffc9a700000000000000000000000000000000000000000000000000000000 == (uint32(arg0)));
    }
    
    /// @custom:selector    0x91d14854
    /// @custom:signature   hasRole(bytes32 arg0, address arg1) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function hasRole(bytes32 arg0, address arg1) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x76baac34
    /// @custom:signature   Unresolved_76baac34(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_76baac34(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(store_s) < 0x02, CustomError_36d32ef0());
        require(arg0 > store_q, CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(store_z > store_p), CustomError_36d32ef0());
        require((store_z - store_p) > (store_z), CustomError_36d32ef0());
        return (store_z) - store_p;
        return 0;
        require(!(arg0 > store_t), CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(arg0 < (store_u)), CustomError_36d32ef0());
        require(arg0 < 0x0de0b6b3a7640000, CustomError_36d32ef0());
    }
    
    /// @custom:selector    0x9e422447
    /// @custom:signature   clamp(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function clamp(uint256 arg0, uint256 arg1, uint256 arg2) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 < arg1);
        return arg1;
        require(arg0 > arg2);
        return arg2;
        return arg0;
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xa85b4e0f
    /// @custom:signature   Unresolved_a85b4e0f(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a85b4e0f(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg1 < 0x02);
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!arg2, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!(arg0 > unresolved_b0459ca2), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!store_t, CustomError_834a8afe());
        require(arg0 > store_i, CustomError_834a8afe());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        require(!(arg0 > unresolved_2ee384cb), CustomError_4cb3183d());
        require((arg0 - unresolved_2ee384cb) > arg0, CustomError_4cb3183d());
        require(!0, CustomError_4cb3183d());
        require(!(0 < 0x0de0b6b3a7640000), CustomError_4cb3183d());
        require(!0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        if (store_s < 0x02) {
            require(bytes1(store_s) < 0x02, CustomError_36d32ef0());
            require(store_t > store_q, CustomError_36d32ef0());
            require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
            require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        }
        require(!(store_t > store_t), CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(store_t < (store_u)), CustomError_36d32ef0());
        require(store_t < 0x0de0b6b3a7640000, CustomError_36d32ef0());
        if (!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000) {
            require(!((0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_834a8afe());
            require(!((((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d)), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require(!0, CustomError_834a8afe());
        }
    }
    
    /// @custom:selector    0xf6392d22
    /// @custom:signature   Unresolved_f6392d22(uint256 arg0, uint256 arg1) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_f6392d22(uint256 arg0, uint256 arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_834a8afe());
        require(arg0 > store_f, CustomError_834a8afe());
        require(!arg1);
        require(!(((arg1 * arg0) / arg1) == arg0) | !arg1);
        require(!store_aa);
        return (arg1 * arg0) / store_aa;
        return 0;
    }
    
    /// @custom:selector    0xc5a0bad5
    /// @custom:signature   Unresolved_c5a0bad5(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_c5a0bad5(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0);
        require(!arg0 < 0x0de0b6b3a7640000);
        require(!0x0de0b6b3a7640000);
        return 0;
        require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000);
        require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21);
        return 0x0de0b6b3a7640000;
        require(!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000);
        require(!store_d);
        require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21);
        return 0x0de0b6b3a7640000;
        require(!(((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d));
        require(!store_d);
        return 0x0de0b6b3a7640000;
        require(!arg0);
        require(arg0 == 0x0de0b6b3a7640000);
        return 0x0de0b6b3a7640000;
        return 0;
    }
    
    /// @custom:selector    0x73878d35
    /// @custom:signature   Unresolved_73878d35(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_73878d35(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        require(!arg0 > unresolved_2ee384cb);
        require((arg0 - unresolved_2ee384cb) > arg0);
        require(!0);
        require(!0 < 0x0de0b6b3a7640000);
        require(!0x0de0b6b3a7640000);
        return 0;
        require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000);
        require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21);
        return 0x0de0b6b3a7640000;
        require(!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000);
        require(!store_d);
        require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21);
        return 0x0de0b6b3a7640000;
        require(!(((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d));
        require(!store_d);
        return 0x0de0b6b3a7640000;
        require(!0);
        require(0 == 0x0de0b6b3a7640000);
        return 0x0de0b6b3a7640000;
        return 0;
    }
    
    /// @custom:selector    0xe093a157
    /// @custom:signature   abs(uint256 arg0, uint256 arg1) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function abs(uint256 arg0, uint256 arg1) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 < arg1);
        require((arg1 - arg0) > arg1);
        return arg1 - arg0;
    }
    
    /// @custom:selector    0x9b521931
    /// @custom:signature   Unresolved_9b521931(uint256 arg0) public pure returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9b521931(uint256 arg0) public pure returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0);
        require(!arg0 < 0x0de0b6b3a7640000);
        return 0x0de0b6b3a7640000;
        return arg0;
        return 0;
    }
    
    /// @custom:selector    0xb1319812
    /// @custom:signature   Unresolved_b1319812(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b1319812(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x872f56ef
    /// @custom:signature   Unresolved_872f56ef(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_872f56ef(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e2517d3f());
        unresolved_15a27c99 = (address(arg0)) | (uint96(unresolved_15a27c99));
        emit Event_0ea7ceaa(address(arg0));
    }
    
    /// @custom:selector    0x38b2718e
    /// @custom:signature   Unresolved_38b2718e(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_38b2718e(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        require(arg0 < unresolved_b0459ca2);
        require(0 < unresolved_1ec473db);
        return 0;
        require((0 - unresolved_1ec473db) > 0);
        require(!store_ac);
        require((0 - unresolved_1ec473db) > (store_e / store_ac));
        return unresolved_38a80447;
        require(!(((store_n * (0 - unresolved_1ec473db)) / store_n) == (0 - unresolved_1ec473db)) | !store_n);
        require((unresolved_f8294c5d - unresolved_b0459ca2) > unresolved_f8294c5d);
    }
    
    /// @custom:selector    0x36568abe
    /// @custom:signature   renounceRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function renounceRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(address(arg1) - msg.sender, CustomError_6697b232());
        var_a = address(arg1);
        require(!bytes1(storage_map_a[var_a]));
        var_a = address(arg1);
        storage_map_a[var_a] = uint248(storage_map_a[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0xe1966fc4
    /// @custom:signature   Unresolved_e1966fc4(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_e1966fc4(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < 0x02);
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!arg0 < 0x02);
        require(arg0);
        return 0x06f05b59d3b20000;
        return 0x0de0b6b3a7640000;
    }
    
    /// @custom:selector    0x672ba933
    /// @custom:signature   Unresolved_672ba933(uint256 arg0, uint256 arg1, address arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint128", "bytes16", "int128"]
    function Unresolved_672ba933(uint256 arg0, uint256 arg1, address arg2) public view {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(msg.sender - (address(unresolved_15a27c99)), CustomError_82b42900());
        require(arg0 - (arg1), CustomError_834a8afe());
        require(!arg0);
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!address(0 + (arg0 + 0x20)));
        require(!0 < (arg1));
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        require((arg1 + 0x20) + ((arg1 + 0x20) + 0) > 0xffffffffffffffff);
        require(((var_g + (uint248((((arg1 + 0x20) + ((arg1 + 0x20) + 0) << 0x05) + 0x20) + 0x1f))) < var_g) | ((var_g + (uint248((((arg1 + 0x20) + ((arg1 + 0x20) + 0) << 0x05) + 0x20) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_g = var_g + (uint248((((arg1 + 0x20) + ((arg1 + 0x20) + 0) << 0x05) + 0x20) + 0x1f));
        require((0x20 + (((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0))) < ((0x20 + (((0x04 + arg1) + 0x20) + ((arg1 + 0x20) + 0))) + ((arg1 + 0x20) + ((arg1 + 0x20) + 0) << 0x06)));
        require(((var_g + 0x40) < var_g) | ((var_g + 0x40) > 0xffffffffffffffff));
        var_g = var_g + 0x40;
        require((0x20 + ((arg1 + 0x20) + ((arg1 + 0x20) + 0))) - (address(0x20 + ((arg1 + 0x20) + ((arg1 + 0x20) + 0)))));
        require(!var_g.length, CustomError_1efc5f5e());
        require(!(address(var_h)), CustomError_1efc5f5e());
        require(!(address(var_h) > 0), CustomError_1efc5f5e());
        require(!(address(var_i) < unresolved_94444b48), CustomError_1efc5f5e());
        require(!(address(var_i) < unresolved_94444b48), CustomError_1efc5f5e());
        require(!(!(address(var_i)) < unresolved_94444b48), CustomError_1efc5f5e());
        require(!(address(var_i)), CustomError_1efc5f5e());
    }
    
    /// @custom:selector    0x099e9d63
    /// @custom:signature   Unresolved_099e9d63(uint256 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_099e9d63(uint256 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        if (arg0 < unresolved_44f196b9) {
            require(arg0 < unresolved_44f196b9);
            require(!0 < store_d);
            require(!0);
            require(!0 < 0x0de0b6b3a7640000);
            require(!0x0de0b6b3a7640000);
            return 0;
            require(0 > store_d);
            return store_d - 0;
            require((store_d - 0) > store_d);
            require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000);
            require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21);
            require(0x0de0b6b3a7640000 > store_d);
            return store_d - 0x0de0b6b3a7640000;
            return 0;
            require((store_d - 0x0de0b6b3a7640000) > store_d);
            require(!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000);
            require(!store_d);
            require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21);
            require(!(((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d));
            require(!store_d);
            require(!0);
        }
        require((arg0 - unresolved_44f196b9) > arg0);
    }
    
    /// @custom:selector    0x91846bab
    /// @custom:signature   Unresolved_91846bab() public view
    function Unresolved_91846bab() public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_82b42900());
        require(((var_c + 0x03a0) > 0xffffffffffffffff) | ((var_c + 0x03a0) < var_c), CustomError_82b42900());
        uint256 var_c = var_c + 0x03a0;
        require(((var_c + 0x0100) < var_c) | ((var_c + 0x0100) > 0xffffffffffffffff), CustomError_82b42900());
    }
    
    /// @custom:selector    0xae12b175
    /// @custom:signature   Unresolved_ae12b175(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public pure
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["uint256", "bytes32", "int256"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    /// @param              arg9 ["uint256", "bytes32", "int256"]
    /// @param              arg10 ["uint256", "bytes32", "int256"]
    /// @param              arg11 ["uint256", "bytes32", "int256"]
    /// @param              arg12 ["uint256", "bytes32", "int256"]
    /// @param              arg13 ["uint256", "bytes32", "int256"]
    /// @param              arg14 ["uint256", "bytes32", "int256"]
    function Unresolved_ae12b175(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, uint256 arg7, uint256 arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12, uint256 arg13, uint256 arg14) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x0560);
        require(((var_a + 0x03a0) > 0xffffffffffffffff) | ((var_a + 0x03a0) < var_a));
        uint256 var_a = var_a + 0x03a0;
        require(!0x0203 < msg.data.length);
        require(((var_a + 0x0100) < var_a) | ((var_a + 0x0100) > 0xffffffffffffffff));
        var_a = var_a + 0x0100;
        require(0x02e4 > msg.data.length);
        require(0x01e4 < 0x02e4);
        require(!0x0303 < msg.data.length);
    }
    
    /// @custom:selector    0xb86ec9e7
    /// @custom:signature   Unresolved_b86ec9e7(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_b86ec9e7(uint256 arg0, uint256 arg1, uint256 arg2) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg2 < 0x02);
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!(arg1 > unresolved_b0459ca2), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!arg0, CustomError_834a8afe());
        require(arg1 > store_i, CustomError_834a8afe());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg1 > store_i, CustomError_834a8afe());
        require(!(arg1 > unresolved_2ee384cb), CustomError_4cb3183d());
        require((arg1 - unresolved_2ee384cb) > arg1, CustomError_4cb3183d());
        require(!0, CustomError_4cb3183d());
        require(!(0 < 0x0de0b6b3a7640000), CustomError_4cb3183d());
        require(!0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        if (store_s < 0x02) {
            require(bytes1(store_s) < 0x02, CustomError_36d32ef0());
            require(arg0 > store_q, CustomError_36d32ef0());
            require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
            require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        }
        require(!(arg0 > store_t), CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(arg0 < (store_u)), CustomError_36d32ef0());
        require(arg0 < 0x0de0b6b3a7640000, CustomError_36d32ef0());
        if (!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000) {
            require(!((0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_834a8afe());
            require(!((((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d)), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require(!0, CustomError_834a8afe());
        }
        return 0;
    }
    
    /// @custom:selector    0x147e291f
    /// @custom:signature   toggleEmergencyPause() public payable
    function toggleEmergencyPause() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_82b42900());
        emergencyPaused = (uint248(emergencyPaused)) | (bytes1(!emergencyPaused));
        emit EmergencyPauseToggled(bytes1(!emergencyPaused));
    }
    
    /// @custom:selector    0xebf279d3
    /// @custom:signature   Unresolved_ebf279d3(uint256 arg0, uint256 arg1) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_ebf279d3(uint256 arg0, uint256 arg1) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(!arg1 < 0x02);
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!(arg1 < 0x02), CustomError_4cb3183d());
        require(arg1, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        require(arg0 < unresolved_b0459ca2, CustomError_4cb3183d());
        require(0 < unresolved_1ec473db, CustomError_4cb3183d());
        require((0 - unresolved_1ec473db) > 0, CustomError_4cb3183d());
        require(!store_ac, CustomError_4cb3183d());
        require((0 - unresolved_1ec473db) > (store_e / store_ac), CustomError_4cb3183d());
        require(!(((store_n * (0 - unresolved_1ec473db)) / store_n) == (0 - unresolved_1ec473db) | !store_n), CustomError_4cb3183d());
        require((unresolved_f8294c5d - unresolved_b0459ca2) > unresolved_f8294c5d, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg0 > store_i, CustomError_834a8afe());
        if (!arg0 < store_d) {
        }
    }
    
    /// @custom:selector    0xdac0eb07
    /// @custom:signature   B(uint256 arg0) public view returns (bool)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function B(uint256 arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(store_s) < 0x02, CustomError_36d32ef0());
        require(arg0 > store_q, CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        return store_z;
        require(!(arg0 > store_t), CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(arg0 < (store_u)), CustomError_36d32ef0());
        require(arg0 < 0x0de0b6b3a7640000, CustomError_36d32ef0());
        return store_ae;
    }
    
    /// @custom:selector    0xc3257131
    /// @custom:signature   Unresolved_c3257131(address arg0, uint256 arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_c3257131(address arg0, uint256 arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = arg1;
        return abi.encodePacked(address(storage_map_a[var_a]), storage_map_a[var_a] >> 0x80, address(storage_map_r[var_a]));
    }
    
    /// @custom:selector    0x0bd85e1b
    /// @custom:signature   Unresolved_0bd85e1b(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_0bd85e1b(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(!arg2 < 0x02);
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(!arg0, CustomError_834a8afe());
        require(arg1 > store_i, CustomError_834a8afe());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(arg1 > store_i, CustomError_834a8afe());
        require(!(arg1 > unresolved_2ee384cb), CustomError_4cb3183d());
        require((arg1 - unresolved_2ee384cb) > arg1, CustomError_4cb3183d());
        require(!0, CustomError_4cb3183d());
        require(!(0 < 0x0de0b6b3a7640000), CustomError_4cb3183d());
        require(!0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000, CustomError_4cb3183d());
        require(0x0de0b6b3a7640000 > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        require(bytes1(emergencyPaused), CustomError_4cb3183d());
        if (store_s < 0x02) {
            require(bytes1(store_s) < 0x02, CustomError_36d32ef0());
            require(arg0 > store_q, CustomError_36d32ef0());
            require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
            require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        }
        require(!(arg0 > store_t), CustomError_36d32ef0());
        require((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > 0xff, CustomError_36d32ef0());
        require(!((bytes1(store_s) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) < 0x08), CustomError_36d32ef0());
        require(!(arg0 < (store_u)), CustomError_36d32ef0());
        require(arg0 < 0x0de0b6b3a7640000, CustomError_36d32ef0());
        if (!(0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000) {
            require(!((0x0de0b6b3a7640000 == 0x0de0b6b3a7640000) | !0x0de0b6b3a7640000), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require((0xc097ce7bc90715b34b9f1000000000 / store_d) > 0x12725dd1d243aba0e75fe645cc4873f9e65afe688c928e1f21, CustomError_834a8afe());
            require(!((((0xc097ce7bc90715b34b9f1000000000 / store_d) * 0x0de0b6b3a7640000) / (0xc097ce7bc90715b34b9f1000000000 / store_d) == 0x0de0b6b3a7640000) | (!0xc097ce7bc90715b34b9f1000000000 / store_d)), CustomError_834a8afe());
            require(!store_d, CustomError_834a8afe());
            require(!0, CustomError_834a8afe());
        }
    }
}