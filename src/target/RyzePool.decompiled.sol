// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : Ryze cbBTC-USDC Pool (target) — also the LP ERC-20
// Address  : 0x40F3DAaE59BfE03f9Fb019Bb089Bb0C381DE27Cf  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 15256 bytes runtime, keccak256(runtime)=0x18c65ae47eee1309d92b9dcb52ddee0fd09959cb680a054bb2937067f49eec9d
// Tool     : heimdall-rs v0.9.2  `decompile --include-sol`
// Note     : Identical bytecode deployed at sibling pool 0x22f902cEfcF8b0bEc6489Cb8ac11FdDa9B2aF125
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
    uint256 public constant decimals = 18;
    
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_w;
    address public treasury;
    bytes32 store_an;
    bytes32 store_r;
    uint256 store_aa;
    address storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)];
    bytes32 store_ap;
    uint256 public totalSupply;
    uint256 public unresolved_9f68d249;
    bytes32 store_c;
    uint256 public getAssetsLength;
    address public protocolAddress;
    uint256 store_ak;
    address public owner;
    address public distributionAddress;
    uint256 public unresolved_e1643f55;
    mapping(bytes32 => bytes32) storage_map_n;
    uint256 public unresolved_ea6b3bbb;
    address public poolFactory;
    uint256 public unresolved_9c7d90e1;
    bool public unresolved_17832567;
    mapping(bytes32 => bytes32) storage_map_o;
    mapping(bytes32 => bytes32) storage_map_v;
    uint256 public unresolved_c581dedd;
    address public unresolved_7a2f2eef;
    uint256 public unresolved_4c2596be;
    address public unresolved_d613cc26;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_a;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_t;
    bytes32 store_q;
    mapping(bytes32 => bytes32) storage_map_ab;
    bytes public upgradeProposal;
    bool public params;
    bytes32 store_ao;
    address public unresolved_20786fd0;
    uint256 public unresolved_21693af5;
    uint256 public unresolved_31611e3d;
    mapping(bytes32 => bytes32) storage_map_m;
    bytes32 store_ar;
    mapping(bytes32 => bytes32) storage_map_u;
    mapping(bytes32 => bytes32) storage_map_l;
    uint256 public unresolved_8dc4e472;
    bytes32 store_aq;
    
    error OwnableInvalidOwner(address);
    event Transfer(address, address, uint256);
    event ParamsUpdated();
    event Event_e442b8f2();
    event LPTokensBurned(address, uint256);
    event Event_436d1374();
    event Approval(address, address, uint256);
    event Event_05f6418e();
    event Event_ce713b96();
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x095ea7b3
    /// @custom:signature   approve(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function approve(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(!msg.sender, CustomError_94280d62());
        require(!(address(arg0)), CustomError_94280d62());
        var_a = address(arg0);
        storage_map_a[var_a] = arg1;
        emit Approval(msg.sender, address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0xa8619732
    /// @custom:signature   Unresolved_a8619732(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_a8619732(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_2c5211c6());
        require(!(bytes1(unresolved_17832567)), CustomError_2c5211c6());
        var_a = address(arg0);
        require(!storage_map_a[var_a], CustomError_2c5211c6());
        require(!storage_map_a[var_a], CustomError_2c5211c6());
        require(!((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) < getAssetsLength), CustomError_2c5211c6());
        require(!arg1, CustomError_2c5211c6());
        require(arg2 < 0, CustomError_2c5211c6());
        require(arg2 == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_2c5211c6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)] < (0 - arg2), CustomError_2c5211c6());
        var_a = var_a;
        require(storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)] - (0 - arg2) > (storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)]));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        address var_e = address(this);
        (bool success, bytes memory ret0) = address(storage_map_g[(0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05]).Unresolved_70a08231(var_e); // staticcall
        require(!arg1, CustomError_2c5211c6());
        require(0 > (0 + (storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)] - (0 - arg2))), CustomError_2c5211c6());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require((0 + (storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)] - (0 - arg2))) < (storage_map_h[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)]), CustomError_2c5211c6());
        var_a = 0x2c5211c600000000000000000000000000000000000000000000000000000000;
        storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)] = (storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)]) - (0 - arg2);
        emit Event_e442b8f2(address(arg0), arg1, arg2, (storage_map_f[((0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff + storage_map_a[var_a]) * 0x05) + keccak256(var_a)]) - (0 - arg2));
        store_c = 0x01;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) < var_h) | ((var_h + 0x20) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
        if (!arg1) {
        }
        require(arg2 < 0, CustomError_c1ab6dc1());
        require(arg2 == 0x8000000000000000000000000000000000000000000000000000000000000000, CustomError_c1ab6dc1());
    }
    
    /// @custom:selector    0x94e3b8e3
    /// @custom:signature   Unresolved_94e3b8e3(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_94e3b8e3(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x2ecc062d
    /// @custom:signature   Unresolved_2ecc062d(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_2ecc062d(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < getAssetsLength);
        require(!arg0 < getAssetsLength);
        var_a = 0x1f;
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(storage_map_l[arg0 * 0x05]).Unresolved_70a08231(var_c); // staticcall
        require(bytes1(unresolved_17832567), CustomError_0abc123b());
        require(0 > (0 + (storage_map_m[(arg0 * 0x05) + keccak256(var_a)])), CustomError_0abc123b());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_n[(arg0 * 0x05) + keccak256(var_a)] > (0 + (storage_map_m[(arg0 * 0x05) + keccak256(var_a)])), CustomError_0abc123b());
        require((0 + (storage_map_m[(arg0 * 0x05) + keccak256(var_a)])) - (storage_map_n[(arg0 * 0x05) + keccak256(var_a)]) > (0 + (storage_map_m[(arg0 * 0x05) + keccak256(var_a)])));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return abi.encodePacked(address(storage_map_l[arg0 * 0x05]), (0 + (storage_map_m[(arg0 * 0x05) + keccak256(var_a)])) - (storage_map_n[(arg0 * 0x05) + keccak256(var_a)]), storage_map_o[(arg0 * 0x05) + keccak256(var_a)], bytes1(storage_map_l[arg0 * 0x05] >> 0xa0));
        return abi.encodePacked(address(storage_map_l[arg0 * 0x05]), 0, storage_map_o[(arg0 * 0x05) + keccak256(var_a)], bytes1(storage_map_l[arg0 * 0x05] >> 0xa0));
        require(0x20 > ret0.length);
        require(((var_j + 0x20) < var_j) | ((var_j + 0x20) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_j = var_j + 0x20;
        require(((var_j + 0x20) - var_j) < 0x20);
        require(bytes1(unresolved_17832567), CustomError_35be3ac8());
        return abi.encodePacked(address(storage_map_l[arg0 * 0x05]), var_j.length, storage_map_o[(arg0 * 0x05) + keccak256(var_a)], bytes1(storage_map_l[arg0 * 0x05] >> 0xa0));
    }
    
    /// @custom:selector    0xdd62ed3e
    /// @custom:signature   allowance(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function allowance(address arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x0a0a4189
    /// @custom:signature   burnLPTokens(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function burnLPTokens(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_3ee5aeb5());
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_e450d38c());
        require(!arg0, CustomError_e450d38c());
        require(!(totalSupply > arg0), CustomError_e450d38c());
        require(!(address(msg.sender)), CustomError_e450d38c());
        var_a = address(msg.sender);
        require(storage_map_a[var_a] < arg0, CustomError_e450d38c());
        var_a = 0xe450d38c00000000000000000000000000000000000000000000000000000000;
        var_a = address(msg.sender);
        storage_map_a[var_a] = storage_map_a[var_a] - arg0;
        totalSupply = totalSupply - arg0;
        emit Transfer(address(msg.sender), 0, arg0);
        emit LPTokensBurned(msg.sender, arg0);
        store_c = 0x01;
    }
    
    /// @custom:selector    0x06fdde03
    /// @custom:signature   name() public view returns (string memory)
    function name() public view returns (string memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!store_q) {
            if (store_q == ((store_q >> 0x01) < 0x20)) {
                if (!store_q) {
                    if (0x01 == (store_q)) {
                        if (0 < (store_q >> 0x01)) {
                            if (((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                uint248 var_d = var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f));
                                return abi.encodePacked(0x20, var_d.length);
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                    var_d = var_d + (uint248((0 - var_d) + 0x1f));
                                    var_d = 0;
                                    return abi.encodePacked(0x20, var_d.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0x95d89b41
    /// @custom:signature   symbol() public view returns (string memory)
    function symbol() public view returns (string memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        if (!store_r) {
            if (store_r == ((store_r >> 0x01) < 0x20)) {
                if (!store_r) {
                    if (0x01 == (store_r)) {
                        if (0 < (store_r >> 0x01)) {
                            if (((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) < var_d) | ((var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                uint248 var_d = var_d + (uint248(((0x20 + (var_d + 0)) - var_d) + 0x1f));
                                return abi.encodePacked(0x20, var_d.length);
                                if (((var_d + (uint248((0 - var_d) + 0x1f))) < var_d) | ((var_d + (uint248((0 - var_d) + 0x1f))) > 0xffffffffffffffff)) {
                                    var_d = var_d + (uint248((0 - var_d) + 0x1f));
                                    var_d = 0;
                                    return abi.encodePacked(0x20, var_d.length);
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    /// @custom:selector    0xb387cb65
    /// @custom:signature   Unresolved_b387cb65(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b387cb65(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c1ab6dc1());
        address var_a = address(arg0);
        storage_map_a[var_a] = (bytes1(arg1)) | (uint248(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x23b872dd
    /// @custom:signature   transferFrom(address arg0, address arg1, uint256 arg2) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function transferFrom(address arg0, address arg1, uint256 arg2) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = msg.sender;
        require(storage_map_a[var_a] < 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_e450d38c());
        require(!(address(arg0)), CustomError_e450d38c());
        require(!(address(arg1)), CustomError_e450d38c());
        var_a = address(arg0);
        require(storage_map_a[var_a] < arg2, CustomError_e450d38c());
        var_a = 0xe450d38c00000000000000000000000000000000000000000000000000000000;
        var_a = address(arg0);
        storage_map_a[var_a] = storage_map_a[var_a] - arg2;
        var_a = address(arg1);
        storage_map_a[var_a] = storage_map_a[var_a] + arg2;
        emit Transfer(address(arg0), address(arg1), arg2);
        return 0x01;
        var_a = 0x96c6fd1e00000000000000000000000000000000000000000000000000000000;
        require(storage_map_a[var_a] < arg2, CustomError_fb8f41b2());
        var_a = 0xfb8f41b200000000000000000000000000000000000000000000000000000000;
        require(!(address(arg0)), CustomError_94280d62());
        require(!msg.sender, CustomError_94280d62());
    }
    
    /// @custom:selector    0x1b76262a
    /// @custom:signature   Unresolved_1b76262a(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_1b76262a(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c1ab6dc1());
        address var_a = address(arg0);
        storage_map_a[var_a] = (bytes1(arg1)) | (uint248(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x70a08231
    /// @custom:signature   balanceOf(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function balanceOf(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0xcf35bdd0
    /// @custom:signature   assets(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function assets(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(!arg0 < getAssetsLength);
        require(!arg0 < getAssetsLength);
        var_b = 0x1f;
        address var_k = address(this);
        (bool success, bytes memory ret0) = address(storage_map_t[arg0 * 0x05]).Unresolved_70a08231(var_k); // staticcall
        require(bytes1(unresolved_17832567), CustomError_0abc123b());
        require(0 > (0 + (storage_map_u[(arg0 * 0x05) + keccak256(var_b)])), CustomError_0abc123b());
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(storage_map_v[(arg0 * 0x05) + keccak256(var_b)] > (0 + (storage_map_u[(arg0 * 0x05) + keccak256(var_b)])), CustomError_0abc123b());
        require((0 + (storage_map_u[(arg0 * 0x05) + keccak256(var_b)])) - (storage_map_v[(arg0 * 0x05) + keccak256(var_b)]) > (0 + (storage_map_u[(arg0 * 0x05) + keccak256(var_b)])));
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        var_b = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_a = var_a + 0xc0;
        return abi.encodePacked(address(var_a.length), bytes1(var_ad), var_ae, var_af, var_ag, var_ah);
        require(0x20 > ret0.length);
        require(((var_a + 0x20) < var_a) | ((var_a + 0x20) > 0xffffffffffffffff));
        var_a = var_a + 0x20;
        require(((var_a + 0x20) - var_a) < 0x20);
        if (unresolved_17832567) {
        }
    }
    
    /// @custom:selector    0xcbffa754
    /// @custom:signature   Unresolved_cbffa754(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_cbffa754(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        unresolved_31611e3d = arg0;
        emit Event_436d1374(unresolved_31611e3d, arg0);
    }
    
    /// @custom:selector    0x032e6d01
    /// @custom:signature   Unresolved_032e6d01(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_032e6d01(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(!arg0 < 0x04);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(arg1 > (arg1 + arg2));
    }
    
    /// @custom:selector    0x6700022e
    /// @custom:signature   Unresolved_6700022e(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, bool arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public pure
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
    function Unresolved_6700022e(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, bool arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x02a0);
        require((msg.data.length - 0x24) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg1 - (address(arg1)));
        require(arg2 - (bytes1(arg2)));
        require((msg.data.length - 0xe4) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        require(arg7 - (address(arg7)));
        require(arg8 - (bytes1(arg8)));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe5c) < 0xe0);
    }
    
    /// @custom:selector    0x9520657f
    /// @custom:signature   Unresolved_9520657f(uint256 arg0) public payable returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_9520657f(uint256 arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - arg0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        store_aa = (bytes1(arg0)) | (uint248(store_aa));
        return ;
    }
    
    /// @custom:selector    0x7a0bcd2b
    /// @custom:signature   Unresolved_7a0bcd2b(uint256 arg0, uint256 arg1, address arg2) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_7a0bcd2b(uint256 arg0, uint256 arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        require(storage_map_a[var_a] < arg0, CustomError_2c5211c6());
        uint256 var_d = arg0;
        require(arg1 > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        (bool success, bytes memory ret0) = address(0xa8d7fa8dc3f026f1214919c3edf439718eae3919).Unresolved_1ebe5ba8(var_d); // delegatecall
        require(!(address(msg.sender)), CustomError_e450d38c());
        var_a = address(msg.sender);
        require(storage_map_a[var_a] < arg0, CustomError_e450d38c());
        var_a = 0xe450d38c00000000000000000000000000000000000000000000000000000000;
        var_a = address(msg.sender);
        var_b = 0;
        storage_map_a[var_a] = storage_map_a[var_a] - arg0;
        totalSupply = totalSupply - arg0;
        emit Transfer(address(msg.sender), 0, arg0);
        require(0 < getAssetsLength);
        require(!0 < getAssetsLength);
        var_a = 0x1f;
        require(!0 < var_a);
        address var_e = address(arg2);
        require(((var_p + 0x80) < var_p) | ((var_p + 0x80) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_p = var_p + 0x80;
        (bool success, bytes memory ret0) = address(storage_map_ab[var_a]).Unresolved_a9059cbb(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(storage_map_ab[var_a]).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        require(!(0x01 == var_a), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        if (0 < var_a) {
            if (0 < var_a) {
            }
        }
    }
    
    /// @custom:selector    0x334c1439
    /// @custom:signature   updateAddresses(address arg0, address arg1, address arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    function updateAddresses(address arg0, address arg1, address arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg2 - (address(arg2)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(!address(arg0)), CustomError_c1ab6dc1());
        require(!(!address(arg1)), CustomError_c1ab6dc1());
        require(!(address(arg2)), CustomError_c1ab6dc1());
        treasury = (uint96(treasury)) | (address(arg0));
        protocolAddress = (address(arg1)) | (uint96(protocolAddress));
        distributionAddress = (address(arg2)) | (uint96(distributionAddress));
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
    
    /// @custom:selector    0xc692a51a
    /// @custom:signature   Unresolved_c692a51a(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_c692a51a(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c1ab6dc1());
        unresolved_d613cc26 = (uint96(unresolved_d613cc26)) | (address(arg0));
    }
    
    /// @custom:selector    0xa9059cbb
    /// @custom:signature   transfer(address arg0, uint256 arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function transfer(address arg0, uint256 arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(!(address(msg.sender)), CustomError_e450d38c());
        require(!(address(arg0)), CustomError_e450d38c());
        address var_a = address(msg.sender);
        require(storage_map_a[var_a] < arg1, CustomError_e450d38c());
        var_a = 0xe450d38c00000000000000000000000000000000000000000000000000000000;
        var_a = address(msg.sender);
        storage_map_a[var_a] = storage_map_a[var_a] - arg1;
        var_a = address(arg0);
        storage_map_a[var_a] = storage_map_a[var_a] + arg1;
        emit Transfer(address(msg.sender), address(arg0), arg1);
        return 0x01;
    }
    
    /// @custom:selector    0x181f444e
    /// @custom:signature   Unresolved_181f444e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    function Unresolved_181f444e(uint256 arg0, uint256 arg1, address arg2, uint256 arg3) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x80);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg2 - (address(arg2)));
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        require(!totalSupply);
        address var_a = msg.sender;
        require(!bytes1(storage_map_a[var_a]));
        var_d = 0xc0;
        require(arg0 > 0x07ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        (bool success, bytes memory ret0) = address(0xa8d7fa8dc3f026f1214919c3edf439718eae3919).Unresolved_9b00081e(var_d); // delegatecall
        require(arg3 > 0xffffffffffffffff);
        require(((var_m + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) < var_m) | ((var_m + (uint248((0x20 + (arg3 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_m = var_m + (uint248((0x20 + (arg3 << 0x05)) + 0x1f));
        require(((0x04 + arg3) + 0x20) < (((0x04 + arg3) + 0x20) + (arg3 << 0x06)));
        require(((var_m + 0x40) > 0xffffffffffffffff) | ((var_m + 0x40) < var_m));
        require((arg3 + 0x20) - (address(arg3 + 0x20)));
        if (0 < getAssetsLength) {
            require(0 < getAssetsLength, CustomError_bf6beed7());
            require(!(0 < getAssetsLength), CustomError_bf6beed7());
        }
        require(!0, CustomError_bf6beed7());
    }
    
    /// @custom:selector    0xedec0530
    /// @custom:signature   isAuthorizedRouter(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isAuthorizedRouter(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_a[var_a]));
    }
    
    /// @custom:selector    0x427f91a6
    /// @custom:signature   tokenIndex(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function tokenIndex(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_a[var_a];
    }
    
    /// @custom:selector    0x25454dc7
    /// @custom:signature   Unresolved_25454dc7(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_25454dc7(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        require(!bytes1(storage_map_a[var_a]));
        require(address(arg0));
        require(address(arg1));
        require(!arg2);
        var_a = address(arg1);
        require(!storage_map_a[var_a]);
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_d); // staticcall
        require(0 < arg2, CustomError_bb55fd27());
        address var_f = address(arg0);
        require(((var_h + 0x80) < var_h) | ((var_h + 0x80) > 0xffffffffffffffff));
        uint256 var_h = var_h + 0x80;
        (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb(var_f); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg1).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        store_c = 0x01;
        require(!(0x01 == var_a), CustomError_5274afe7());
        store_c = 0x01;
        require(0x20 > ret0.length);
        require(((var_h + 0x20) < var_h) | ((var_h + 0x20) > 0xffffffffffffffff));
        var_h = var_h + 0x20;
        require(((var_h + 0x20) - var_h) < 0x20);
    }
    
    /// @custom:selector    0x0ada9e86
    /// @custom:signature   Unresolved_0ada9e86(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_0ada9e86(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xe0, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(arg0 > 0x02c68af0bb140000), CustomError_a86b6512());
        require(!(arg0 > 0x02c68af0bb140000), CustomError_a86b6512());
        require(!(arg0 > 0x02c68af0bb140000), CustomError_a86b6512());
        require(arg0 > 0x02c68af0bb140000, CustomError_a86b6512());
        require(arg2 - arg2);
        require(arg2, CustomError_a86b6512());
        require(arg3 > 0x0de0b6b3a7640000, CustomError_a86b6512());
        require(arg4, CustomError_a86b6512());
        require(!(!arg4 < 0x06f05b59d3b20000), CustomError_a86b6512());
        require(arg4, CustomError_a86b6512());
    }
    
    /// @custom:selector    0x6db79437
    /// @custom:signature   updateFees(uint256 arg0, uint256 arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function updateFees(uint256 arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40, CustomError_118cdaa7());
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(arg0 > 0x02c68af0bb140000, CustomError_a86b6512());
        require(arg1 > 0x02c68af0bb140000, CustomError_a86b6512());
        params = arg0;
        store_ak = arg1;
        emit ParamsUpdated();
    }
    
    /// @custom:selector    0x1f3af16b
    /// @custom:signature   Unresolved_1f3af16b(uint256 arg0) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_1f3af16b(uint256 arg0) public payable returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < getAssetsLength);
        require(!arg0 < getAssetsLength);
        var_a = 0x1f;
        address var_c = address(this);
        (bool success, bytes memory ret0) = address(storage_map_l[arg0 * 0x05]).Unresolved_70a08231(var_c); // staticcall
        return abi.encodePacked(address(storage_map_l[arg0 * 0x05]), 0, storage_map_o[(arg0 * 0x05) + keccak256(var_a)], bytes1(storage_map_l[arg0 * 0x05] >> 0xa0), storage_map_m[(arg0 * 0x05) + keccak256(var_a)], storage_map_n[(arg0 * 0x05) + keccak256(var_a)]);
        require(0x20 > ret0.length);
        require(((var_i + 0x20) < var_i) | ((var_i + 0x20) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_i = var_i + 0x20;
        require(((var_i + 0x20) - var_i) < 0x20);
        return abi.encodePacked(address(storage_map_l[arg0 * 0x05]), var_i.length, storage_map_o[(arg0 * 0x05) + keccak256(var_a)], bytes1(storage_map_l[arg0 * 0x05] >> 0xa0), storage_map_m[(arg0 * 0x05) + keccak256(var_a)], storage_map_n[(arg0 * 0x05) + keccak256(var_a)]);
    }
    
    /// @custom:selector    0x73626108
    /// @custom:signature   Unresolved_73626108() public payable
    function Unresolved_73626108() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(store_c == 0x02, CustomError_3ee5aeb5());
        store_c = 0x02;
        address var_a = msg.sender;
        require(!(bytes1(storage_map_a[var_a])), CustomError_35be3ac8());
        require(bytes1(unresolved_17832567), CustomError_35be3ac8());
        unresolved_17832567 = 0x01 | (uint248(unresolved_17832567));
        emit Event_05f6418e(msg.sender);
        store_c = 0x01;
    }
    
    /// @custom:selector    0xa5bde596
    /// @custom:signature   Unresolved_a5bde596(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, bool arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public pure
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
    function Unresolved_a5bde596(uint256 arg0, address arg1, bool arg2, uint256 arg3, uint256 arg4, uint256 arg5, uint256 arg6, address arg7, bool arg8, uint256 arg9, uint256 arg10, uint256 arg11, uint256 arg12) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x02a0);
        require((msg.data.length - 0x24) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        uint256 var_a = var_a + 0xc0;
        require(arg1 - (address(arg1)));
        require(arg2 - (bytes1(arg2)));
        require((msg.data.length - 0xe4) < 0xc0);
        require(((var_a + 0xc0) > 0xffffffffffffffff) | ((var_a + 0xc0) < var_a));
        require(arg7 - (address(arg7)));
        require(arg8 - (bytes1(arg8)));
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe5c) < 0xe0);
    }
    
    /// @custom:selector    0xcba0ae93
    /// @custom:signature   initialize(uint256[] arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function initialize(uint256[] arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 - (address(arg1)));
        require(store_c == 0x02, CustomError_35be3ac8());
        store_c = 0x02;
        require(arg0 > 0xffffffffffffffff, CustomError_35be3ac8());
        require(((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) < var_c) | ((var_c + (uint248((0x20 + (arg0 << 0x05)) + 0x1f))) > 0xffffffffffffffff), CustomError_35be3ac8());
        require(((0x04 + arg0) + 0x20) < (((0x04 + arg0) + 0x20) + (arg0 << 0x05)), CustomError_35be3ac8());
        require(!totalSupply, CustomError_35be3ac8());
        require(totalSupply, CustomError_35be3ac8());
        require(!(address(arg1)), CustomError_c1ab6dc1());
    }
    
    /// @custom:selector    0x6abcbd36
    /// @custom:signature   Unresolved_6abcbd36() public payable
    function Unresolved_6abcbd36() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require((uint64(upgradeProposal >> 0xa0) + 0x02a300) < (uint64(upgradeProposal >> 0xa0)), CustomError_35be3ac8());
        require(!(block.timestamp < (uint64(upgradeProposal >> 0xa0) + 0x02a300)), CustomError_35be3ac8());
        require(block.timestamp < (uint64(upgradeProposal >> 0xa0) + 0x02a300), CustomError_35be3ac8());
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(upgradeProposal).Unresolved_e816b393(var_d); // staticcall
        require(!0, CustomError_35be3ac8());
        unresolved_20786fd0 = (address(upgradeProposal)) | (uint96(unresolved_20786fd0));
        upgradeProposal = uint32(upgradeProposal);
        emit Event_ce713b96(address(unresolved_20786fd0), address(upgradeProposal));
        require(0x20 > ret0.length);
        require(((var_e + 0x20) < var_e) | ((var_e + 0x20) > 0xffffffffffffffff));
        uint256 var_e = var_e + 0x20;
        require(((var_e + 0x20) - var_e) < 0x20);
        require(var_e.length - var_e.length, CustomError_35be3ac8());
        require(!var_e.length, CustomError_35be3ac8());
        unresolved_20786fd0 = (address(upgradeProposal)) | (uint96(unresolved_20786fd0));
        upgradeProposal = uint32(upgradeProposal);
        emit Event_ce713b96(address(unresolved_20786fd0), address(upgradeProposal));
        require(!(address(upgradeProposal)), CustomError_35be3ac8());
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
    
    /// @custom:selector    0x8b48b4de
    /// @custom:signature   Unresolved_8b48b4de(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_8b48b4de(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c1ab6dc1());
        unresolved_7a2f2eef = (uint96(unresolved_7a2f2eef)) | (address(arg0));
    }
    
    /// @custom:selector    0xa742ff2c
    /// @custom:signature   Unresolved_a742ff2c(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_a742ff2c(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_c1ab6dc1());
        upgradeProposal = (uint64(block.timestamp << 0xa0)) | (address(arg0) | (uint32(upgradeProposal)));
    }
    
    /// @custom:selector    0xc1ea24f3
    /// @custom:signature   Unresolved_c1ea24f3(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_c1ea24f3(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg4 - (address(arg4)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg7 - (address(arg7)));
        require(arg8 - arg8);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        uint256 var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0x327d4ca5
    /// @custom:signature   Unresolved_327d4ca5(address arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, address arg5) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    /// @param              arg5 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_327d4ca5(address arg0, uint256 arg1, uint256 arg2, address arg3, uint256 arg4, address arg5) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xc0);
        require(arg0 - (address(arg0)));
        require(arg3 - (address(arg3)));
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg5 - (address(arg5)));
        require(store_c == 0x02);
        store_c = 0x02;
        address var_a = msg.sender;
        require(!bytes1(storage_map_a[var_a]));
        require(address(arg0));
        require(!address(arg3));
        require(arg1);
        require(!arg2);
        require(!bytes1(store_ap));
        require(arg4 > 0xffffffffffffffff);
        require(((var_d + (uint248((0x20 + (arg4 << 0x05)) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (arg4 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_d = var_d + (uint248((0x20 + (arg4 << 0x05)) + 0x1f));
        require(((0x04 + arg4) + 0x20) < (((0x04 + arg4) + 0x20) + (arg4 << 0x06)));
        require(((var_d + 0x40) > 0xffffffffffffffff) | ((var_d + 0x40) < var_d));
        var_d = var_d + 0x40;
        require((arg4 + 0x20) - (address(arg4 + 0x20)));
        if (0 < getAssetsLength) {
            require(0 < getAssetsLength, CustomError_bf6beed7());
            require(!(0 < getAssetsLength), CustomError_bf6beed7());
        }
        require(!0, CustomError_bf6beed7());
        require(!(address(arg5)), CustomError_35be3ac8());
        require(!totalSupply, CustomError_35be3ac8());
        require(((var_d + 0xc0) > 0xffffffffffffffff) | ((var_d + 0xc0) < var_d), CustomError_35be3ac8());
        require(!totalSupply, CustomError_35be3ac8());
    }
    
    /// @custom:selector    0xe30bc40a
    /// @custom:signature   Unresolved_e30bc40a(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg5 ["uint256", "bytes32", "int256"]
    /// @param              arg6 ["uint256", "bytes32", "int256"]
    /// @param              arg7 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg8 ["uint256", "bytes32", "int256"]
    function Unresolved_e30bc40a(address arg0, address arg1, uint256 arg2, uint256 arg3, address arg4, uint256 arg5, uint256 arg6, address arg7, uint256 arg8) public pure {
        require(msg.value);
        require((msg.data.length + 0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc) < 0x0120);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(arg4 - (address(arg4)));
        require(arg5 > 0xffffffffffffffff);
        require(arg5 > 0xffffffffffffffff);
        require(arg7 - (address(arg7)));
        require(arg8 - arg8);
        require(((var_a + 0xa0) > 0xffffffffffffffff) | ((var_a + 0xa0) < var_a));
        uint256 var_a = var_a + 0xa0;
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
}