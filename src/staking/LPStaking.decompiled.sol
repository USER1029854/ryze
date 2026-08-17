// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : LPStaking — holds 100% of pool LP; stake/unstake/rewards; AccessControl; rescueERC20
// Address  : 0x5C6fBb8551E632dFA07DF3FcD98d1f3AA4F11252  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 8437 bytes runtime, keccak256(runtime)=0xc9008dd0b7281fb3ece86cbe18889c51ba7f8e505aa7ccbc560ad89964d86ac7
// Tool     : heimdall-rs v0.9.2  `decompile --include-sol`
// Note     : Owner 0x0a2c holds DEFAULT_ADMIN+ADMIN role; MAX LP allowance from owner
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
    uint256 public constant pool = 370813540222731207576760124510083475663581226959;
    uint256 public constant unresolved_bfc36066 = 32;
    uint256 public constant DEFAULT_ADMIN_ROLE = 0;
    uint256 public constant REWARD_DISTRIBUTOR_ROLE = 83262663025069298081982318165743265843828963062358908826641898154482093896777;
    uint256 public constant ADMIN_ROLE = 74447917106227587185069542233768419360415527974423666340979253117352358844277;
    
    address public router;
    bytes32 store_a;
    bytes32 store_d;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_g;
    uint256 public getTotalEligible;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_c;
    
    event RescueERC20(address, address, uint256);
    event EmergencyWithdraw(address, uint256);
    event RoleRevoked(bytes32, address, address);
    error CustomError_00000000();
    event RewardDistributorUpdated(address, bool);
    event RoleGranted(bytes32, address, address);
    event RouterUpdated(address, address);
    event RewardTokenRemoved(address);
    event RewardTokenWhitelisted(address);
    
    /// @custom:selector    0x400d18c5
    /// @custom:signature   Unresolved_400d18c5(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_400d18c5(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg2 > 0xffffffffffffffff);
        require(!(arg2 + 0x23) < msg.data.length);
        require(arg2  > 0xffffffffffffffff);
        require(((arg2 + (arg2  << 0x05)) + 0x24) > msg.data.length, CustomError_3ee5aeb5());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(msg.sender - (address(router)), CustomError_6fdfe141());
        require(!(address(arg0)), CustomError_8d8399bc());
        require(!arg1, CustomError_8d8399bc());
        address var_a = address(arg0);
        require(storage_map_c[var_a] < arg1, CustomError_8d8399bc());
        var_a = 0x8d8399bc00000000000000000000000000000000000000000000000000000000;
        if ((storage_map_c[var_a] - arg1) > storage_map_c[var_a]) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_c[var_a] = storage_map_c[var_a] - arg1;
            require((storage_map_c[var_a] - arg1) > storage_map_c[var_a], CustomError_2c5211c6());
        }
    }
    
    /// @custom:selector    0x80e59f8d
    /// @custom:signature   Unresolved_80e59f8d(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_80e59f8d(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_d92e233d());
        require(!(address(arg0)), CustomError_d92e233d());
        require(!arg1, CustomError_d92e233d());
        var_a = var_a;
        require(bytes1(storage_map_c[var_a]), CustomError_d92e233d());
        emit RewardDistributorUpdated(address(arg0), arg1);
        var_a = var_a;
        storage_map_c[var_a] = 0x01 | (uint248(storage_map_c[var_a]));
        var_a = var_a;
        emit RoleGranted(var_a, address(arg0), msg.sender);
        emit RewardDistributorUpdated(address(arg0), arg1);
        var_a = var_a;
        require(!(bytes1(storage_map_c[var_a])), CustomError_d92e233d());
        var_a = var_a;
        storage_map_c[var_a] = uint248(storage_map_c[var_a]);
        var_a = var_a;
        emit RoleRevoked(var_a, address(arg0), msg.sender);
        emit RewardDistributorUpdated(address(arg0), arg1);
        emit RewardDistributorUpdated(address(arg0), arg1);
        var_a = var_a;
    }
    
    /// @custom:selector    0x218614a5
    /// @custom:signature   Unresolved_218614a5(uint256 arg0) public view returns (address)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function Unresolved_218614a5(uint256 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(!arg0 < store_d);
        require(!arg0 < store_d);
        var_a = 0x06;
        return address(storage_map_e[var_a] >> 0);
    }
    
    /// @custom:selector    0x248a9ca3
    /// @custom:signature   getRoleAdmin(bytes32 arg0) public view returns (uint256)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function getRoleAdmin(bytes32 arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        uint256 var_a = arg0;
        return storage_map_f[var_a];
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
        return !(!bytes1(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0xd547741f
    /// @custom:signature   revokeRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function revokeRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        require(!(bytes1(storage_map_c[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_c[var_a] = uint248(storage_map_c[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0xb32b53ab
    /// @custom:signature   Unresolved_b32b53ab(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b32b53ab(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(storage_map_c[var_a], storage_map_f[var_a], storage_map_g[var_a]);
    }
    
    /// @custom:selector    0x2f2ff15d
    /// @custom:signature   grantRole(bytes32 arg0, address arg1) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function grantRole(bytes32 arg0, address arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_e2517d3f());
        var_a = address(arg1);
        require(bytes1(storage_map_c[var_a]), CustomError_e2517d3f());
        var_a = address(arg1);
        storage_map_c[var_a] = 0x01 | (uint248(storage_map_c[var_a]));
        emit RoleGranted(arg0, address(arg1), msg.sender);
        var_a = 0xe2517d3f00000000000000000000000000000000000000000000000000000000;
    }
    
    /// @custom:selector    0x16934fc4
    /// @custom:signature   stakes(address arg0) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function stakes(address arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(storage_map_c[var_a], storage_map_f[var_a]);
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
    
    /// @custom:selector    0xa8031a1d
    /// @custom:signature   distributeRewards(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function distributeRewards(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        var_a = var_a;
        require(!(bytes1(storage_map_c[var_a])), CustomError_3ee5aeb5());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!address(arg0));
        require(!arg1);
        var_a = address(arg0);
        require(!bytes1(storage_map_c[var_a]));
        require(!getTotalEligible);
        address var_d = address(msg.sender);
        require(((var_h + 0xa0) < var_h) | ((var_h + 0xa0) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_23b872dd(var_d); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        require(getTotalEligible, CustomError_5274afe7());
        require(0x0c9f2c9cd04674edea40000000 - ((arg1 * 0x0c9f2c9cd04674edea40000000) / arg1), CustomError_5274afe7());
        require(!getTotalEligible, CustomError_5274afe7());
        var_a = var_a;
        require(storage_map_c[var_a] > (storage_map_c[var_a] + ((arg1 * 0x0c9f2c9cd04674edea40000000) / getTotalEligible)), CustomError_5274afe7());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(0x01 == var_a), CustomError_5274afe7());
    }
    
    /// @custom:selector    0xb2118a8d
    /// @custom:signature   rescueERC20(address arg0, address arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function rescueERC20(address arg0, address arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_c1ab6dc1());
        require(!(!address(arg0)), CustomError_c1ab6dc1());
        require(!(address(arg1)), CustomError_c1ab6dc1());
        require(address(arg0) == 0x40f3daae59bfe03f9fb019bb089bb0c381de27cf, CustomError_c1ab6dc1());
        require(!arg2);
        address var_d = address(arg1);
        require(((var_g + (uint248(((0x40 + (var_g + 0x24)) - var_g) + 0x1f))) < var_g) | ((var_g + (uint248(((0x40 + (var_g + 0x24)) - var_g) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_d); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg0).code.length), CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit RescueERC20(address(arg0), address(arg1), arg2);
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit RescueERC20(address(arg0), address(arg1), arg2);
        var_a = var_a;
    }
    
    /// @custom:selector    0x7a766460
    /// @custom:signature   getStake(address arg0) public pure
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getStake(address arg0) public pure {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(((var_a + 0x40) > 0xffffffffffffffff) | ((var_a + 0x40) < var_a));
    }
    
    /// @custom:selector    0xf1e42ccd
    /// @custom:signature   claimRewards(address arg0, address arg1) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function claimRewards(address arg0, address arg1) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!address(arg0));
        require(!address(arg1));
        address var_a = address(arg1);
        require(!bytes1(storage_map_c[var_a]));
        require(!bytes1(storage_map_c[var_a]));
        var_a = address(arg1);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x40;
        require(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x60;
        require(!((storage_map_c[var_a] * var_c.length) / storage_map_c[var_a] == var_c.length) | !storage_map_c[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) > var_c.length);
        require((((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) > ((((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) + (var_j)));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) + (var_j));
        address var_l = address(arg0);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_l); // staticcall
        var_l = address(this);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_l); // staticcall
        require(!0 < ((((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) + (var_j)));
        require(0);
        address var_n = address(arg0);
        require(((var_c + (uint248(((0x40 + (var_c + 0x24)) - var_c) + 0x1f))) < var_c) | ((var_c + (uint248(((0x40 + (var_c + 0x24)) - var_c) + 0x1f))) > 0xffffffffffffffff));
        var_c = var_c + (uint248(((0x40 + (var_c + 0x24)) - var_c) + 0x1f));
        (bool success, bytes memory ret0) = address(arg1).Unresolved_a9059cbb(var_n); // call
        require(ret0.length, CustomError_5274afe7());
        require(!(address(arg1).code.length), CustomError_5274afe7());
        address var_q = address(arg0);
        (bool success, bytes memory ret0) = address(arg1).Unresolved_70a08231(var_q); // staticcall
        if (0 > 0) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            require(0 > 0, CustomError_5274afe7());
        }
        require(!(0x01 == var_a), CustomError_5274afe7());
        var_l = address(arg0);
        (bool success, bytes memory ret0) = address(arg1).balanceOf(var_l); // staticcall
        if (0x20 > ret0.length) {
        }
        require(0x20 > ret0.length);
        require(((var_c + 0x20) < var_c) | ((var_c + 0x20) > 0xffffffffffffffff));
        var_c = var_c + 0x20;
        require(((var_c + 0x20) - var_c) < 0x20);
        if (0x20 > ret0.length) {
        }
        store_a = 0x01;
        return 0;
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
        require(!bytes1(storage_map_c[var_a]));
        var_a = address(arg1);
        storage_map_c[var_a] = uint248(storage_map_c[var_a]);
        emit RoleRevoked(arg0, address(arg1), msg.sender);
    }
    
    /// @custom:selector    0x640fbc42
    /// @custom:signature   Unresolved_640fbc42(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_640fbc42(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0x2e17de78
    /// @custom:signature   unstake(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function unstake(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_3ee5aeb5());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!arg0, CustomError_8d8399bc());
        address var_a = msg.sender;
        require(storage_map_c[var_a] < arg0, CustomError_8d8399bc());
        var_a = 0x8d8399bc00000000000000000000000000000000000000000000000000000000;
        if ((storage_map_c[var_a] - arg0) > storage_map_c[var_a]) {
            var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
            storage_map_c[var_a] = storage_map_c[var_a] - arg0;
            require((storage_map_c[var_a] - arg0) > storage_map_c[var_a], CustomError_2c5211c6());
        }
    }
    
    /// @custom:selector    0x416a441a
    /// @custom:signature   getEligibleBalance(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getEligibleBalance(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!address(arg0));
        address var_a = address(arg0);
        return storage_map_c[var_a];
        return 0;
    }
    
    /// @custom:selector    0xa694fc3a
    /// @custom:signature   stake(uint256 arg0) public payable
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    function stake(uint256 arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20, CustomError_3ee5aeb5());
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!arg0, CustomError_2c5211c6());
        address var_a = msg.sender;
        require(storage_map_c[var_a] > (storage_map_c[var_a] + arg0), CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x5225f987
    /// @custom:signature   whitelistedRewardTokens(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function whitelistedRewardTokens(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_c[var_a]));
    }
    
    /// @custom:selector    0x664a6ff3
    /// @custom:signature   totalDistributedByToken(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function totalDistributedByToken(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0xc0d78655
    /// @custom:signature   setRouter(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function setRouter(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_d92e233d());
        require(!(address(arg0)), CustomError_d92e233d());
        router = (address(arg0)) | (uint96(router));
        emit RouterUpdated(address(router), address(arg0));
        var_a = var_a;
    }
    
    /// @custom:selector    0x7a27db57
    /// @custom:signature   getPendingRewards(address arg0, address arg1) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getPendingRewards(address arg0, address arg1) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        require(address(arg0));
        require(!address(arg1));
        address var_a = address(arg1);
        require(!bytes1(storage_map_c[var_a]));
        require(!bytes1(storage_map_c[var_a]));
        require(((var_c + 0x60) < var_c) | ((var_c + 0x60) > 0xffffffffffffffff));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0x60;
        var_a = address(arg1);
        require(((var_c + 0x40) > 0xffffffffffffffff) | ((var_c + 0x40) < var_c));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0x40;
        require(!((storage_map_c[var_a] * var_c.length) / storage_map_c[var_a] == var_c.length) | !storage_map_c[var_a]);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) > var_c.length);
        require((((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) > ((((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) + (var_j)));
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        return (((storage_map_c[var_a] * var_c.length) / 0x0c9f2c9cd04674edea40000000) - var_c.length) + (var_j);
        return 0;
        return 0;
    }
    
    /// @custom:selector    0xe7cf69b5
    /// @custom:signature   Unresolved_e7cf69b5(address arg0) public view returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_e7cf69b5(address arg0) public view returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return storage_map_c[var_a];
    }
    
    /// @custom:selector    0x2ee40908
    /// @custom:signature   stakeFor(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function stakeFor(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        require(!(address(arg0)), CustomError_2c5211c6());
        require(!arg1, CustomError_2c5211c6());
        address var_a = address(arg0);
        require(storage_map_c[var_a] > (storage_map_c[var_a] + arg1), CustomError_2c5211c6());
    }
    
    /// @custom:selector    0x8dcb4061
    /// @custom:signature   stakeAll() public payable
    function stakeAll() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(store_a == 0x02, CustomError_3ee5aeb5());
        store_a = 0x02;
        address var_c = msg.sender;
        (bool success, bytes memory ret0) = address(0x40f3daae59bfe03f9fb019bb089bb0c381de27cf).Unresolved_70a08231(var_c); // staticcall
        require(!0, CustomError_2c5211c6());
        address var_a = msg.sender;
        require(storage_map_c[var_a] > (storage_map_c[var_a] + 0), CustomError_2c5211c6());
        require(0x20 > ret0.length);
        require(((var_f + 0x20) < var_f) | ((var_f + 0x20) > 0xffffffffffffffff));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(!var_f.length, CustomError_2c5211c6());
    }
    
    /// @custom:selector    0xdb2e21bc
    /// @custom:signature   emergencyWithdraw() public payable
    function emergencyWithdraw() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(store_a == 0x02);
        store_a = 0x02;
        address var_a = msg.sender;
        require(!storage_map_c[var_a]);
        storage_map_c[var_a] = 0;
        storage_map_f[var_a] = 0;
        require((getTotalEligible - storage_map_c[var_a]) > getTotalEligible);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        getTotalEligible = getTotalEligible - storage_map_c[var_a];
        require(0 < store_d);
        require(!0 < store_d);
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        address var_e = address(msg.sender);
        require(((var_h + (uint248(((0x40 + (var_h + 0x24)) - var_h) + 0x1f))) < var_h) | ((var_h + (uint248(((0x40 + (var_h + 0x24)) - var_h) + 0x1f))) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(0x40f3daae59bfe03f9fb019bb089bb0c381de27cf).Unresolved_a9059cbb(var_e); // call
        require(ret0.length, CustomError_5274afe7());
        require(!address(0x40f3daae59bfe03f9fb019bb089bb0c381de27cf).code.length, CustomError_5274afe7());
        var_a = 0x5274afe700000000000000000000000000000000000000000000000000000000;
        emit EmergencyWithdraw(msg.sender, storage_map_c[var_a]);
        store_a = 0x01;
        require(!(0x01 == var_a), CustomError_5274afe7());
        emit EmergencyWithdraw(msg.sender, storage_map_c[var_a]);
        store_a = 0x01;
    }
    
    /// @custom:selector    0xd7b50d24
    /// @custom:signature   Unresolved_d7b50d24(address arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_d7b50d24(address arg0, address arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - (address(arg1)));
        var_a = address(arg1);
        return abi.encodePacked(storage_map_c[var_a], storage_map_f[var_a]);
    }
    
    /// @custom:selector    0x3d509c97
    /// @custom:signature   removeRewardToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function removeRewardToken(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_2c5211c6());
        require(!(address(arg0)), CustomError_2c5211c6());
        var_a = address(arg0);
        require(!(bytes1(storage_map_c[var_a])), CustomError_2c5211c6());
        var_a = address(arg0);
        storage_map_c[var_a] = uint248(storage_map_c[var_a]);
        var_a = address(arg0);
        storage_map_c[var_a] = (uint248(storage_map_c[var_a])) | 0x01;
        require(0 < store_d, CustomError_2c5211c6());
        require(!(0 < store_d), CustomError_2c5211c6());
        var_a = 0x06;
        require(address(storage_map_i[var_a] >> 0) == (address(arg0)), CustomError_2c5211c6());
        require((store_d + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff) > store_d, CustomError_2c5211c6());
        emit RewardTokenRemoved(address(arg0));
        var_a = var_a;
    }
    
    /// @custom:selector    0x0230ed15
    /// @custom:signature   whitelistRewardToken(address arg0) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function whitelistRewardToken(address arg0) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(msg.sender);
        require(!(bytes1(storage_map_c[var_a])), CustomError_c1ab6dc1());
        require(!(address(arg0)), CustomError_c1ab6dc1());
        require(address(arg0) == 0x40f3daae59bfe03f9fb019bb089bb0c381de27cf, CustomError_c1ab6dc1());
        var_a = address(arg0);
        require(bytes1(storage_map_c[var_a]), CustomError_2c5211c6());
        var_a = address(arg0);
        require(bytes1(storage_map_c[var_a]), CustomError_fc06cf25());
        require(!(store_d < 0x20), CustomError_f4512bff());
        var_a = address(arg0);
        storage_map_c[var_a] = 0x01 | (uint248(storage_map_c[var_a]));
        require(!(store_d < 0x010000000000000000), CustomError_d92e233d());
        store_d = store_d + 0x01;
        require(!(store_d < store_d), CustomError_d92e233d());
        var_a = 0x06;
        storage_map_j[var_a] = (address(arg0) << 0) | (uint96(storage_map_j[var_a]));
        emit RewardTokenWhitelisted(address(arg0));
        var_a = var_a;
    }
}