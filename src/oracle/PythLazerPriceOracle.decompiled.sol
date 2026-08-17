// SPDX-License-Identifier: UNLICENSED
// =====================================================================
// RECOVERED (DECOMPILED) SOURCE — NOT ORIGINAL, NOT COMPILABLE AS-IS
// =====================================================================
// Role     : PythLazerPriceOracle — swap price source (router.oracle()); Pyth Lazer pull oracle
// Address  : 0x379dDf0B33aEf387426Bb9d30990A6c8CE3479F2  (Base / chainid 8453)
// Verified : NO (unverified on Etherscan V2 and Blockscout as of 2026-08-16)
// Bytecode : 10138 bytes runtime, keccak256(runtime)=0xcc7b0ce3c5325c648406a13342f734e7a9faac6ffa6700f78fe6494b9958461a
// Tool     : heimdall-rs v0.9.2  `decompile --include-sol`
// Note     : Reads Pyth Lazer 0xacea761c...; trusted-signer gated; Ownable(0x0a2c)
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
    uint256 public constant pythLazer = 987175075788520374886829717629370415426877387905;
    string public constant name = "PythProOracle";
    
    address public owner;
    mapping(bytes32 => bytes32) storage_map_f;
    mapping(bytes32 => bytes32) storage_map_d;
    mapping(bytes32 => bytes32) storage_map_b;
    mapping(bytes32 => bytes32) storage_map_i;
    mapping(bytes32 => bytes32) storage_map_k;
    mapping(bytes32 => bytes32) storage_map_h;
    mapping(bytes32 => bytes32) storage_map_g;
    mapping(bytes32 => bytes32) storage_map_e;
    mapping(bytes32 => bytes32) storage_map_j;
    mapping(bytes32 => bytes32) storage_map_c;
    
    event RescueERC20(address, address, uint256);
    error OwnableInvalidOwner(address);
    event Event_7b9fca71();
    event RescueETH(address, uint256);
    event TrustedSignerSet(address, bool);
    event OwnershipTransferred(address, address);
    
    /// @custom:selector    0x715018a6
    /// @custom:signature   renounceOwnership() public payable
    function renounceOwnership() public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        owner = uint96(owner);
        emit OwnershipTransferred(address(owner), 0);
    }
    
    /// @custom:selector    0x099a04e5
    /// @custom:signature   rescueETH(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function rescueETH(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_d743df6a());
        require(arg1 - 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, CustomError_d743df6a());
        (bool success, bytes memory ret0) = address(arg0).transfer(address(this).balance);
        require(!ret0.length, CustomError_d743df6a());
        emit RescueETH(address(arg0), address(this).balance);
        require(ret0.length > 0xffffffffffffffff, CustomError_d743df6a());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff), CustomError_d743df6a());
        (bool success, bytes memory ret0) = address(arg0).transfer(arg1);
        require(!ret0.length, CustomError_d743df6a());
        emit RescueETH(address(arg0), arg1);
        require(ret0.length > 0xffffffffffffffff, CustomError_06930594());
        require(((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) < var_d) | ((var_d + (uint248((0x20 + (0x1f + ret0.length)) + 0x1f))) > 0xffffffffffffffff), CustomError_06930594());
    }
    
    /// @custom:selector    0xbacf9946
    /// @custom:signature   Unresolved_bacf9946(address arg0, uint256 arg1) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_bacf9946(address arg0, uint256 arg1) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 - (address(arg0)));
        require(arg1 - arg1);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_06930594());
        address var_a = address(arg0);
        storage_map_b[var_a] = (bytes1(arg1)) | (uint248(storage_map_b[var_a]));
        emit TrustedSignerSet(address(arg0), arg1);
    }
    
    /// @custom:selector    0xe224aa00
    /// @custom:signature   Unresolved_e224aa00(uint256 arg0, uint256 arg1, uint256 arg2) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_e224aa00(uint256 arg0, uint256 arg1, uint256 arg2) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(arg0 == (arg1), CustomError_06930594());
        require(!(arg0 == (arg1)), CustomError_06930594());
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
        require(!(!address(0 + (arg0 + 0x20))), CustomError_06930594());
        require(!(!address(0 + (arg0 + 0x20))), CustomError_06930594());
        require(!(!address(0 + (arg0 + 0x20))), CustomError_06930594());
        require(!(address(0 + (arg0 + 0x20))), CustomError_06930594());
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
        address var_a = address(arg0);
        storage_map_b[var_a] = 0x01 | (uint248(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xb939b830
    /// @custom:signature   Unresolved_b939b830(address arg0) public payable returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_b939b830(address arg0) public payable returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(address(arg0) > 0xffffffff), CustomError_d743df6a());
        require(((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff), CustomError_d743df6a());
        uint256 var_c = var_c + 0x40;
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        require(!ret0.length, CustomError_d743df6a());
        require(0x12 > 0x4d, CustomError_d743df6a());
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c), CustomError_d743df6a());
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        var_c = var_c + 0xc0;
        require(!(bytes1(storage_map_g[var_d] >> 0x08)), CustomError_d743df6a());
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), CustomError_d743df6a());
        var_d = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_c[var_d] >> 0x90)), CustomError_d743df6a());
        require(!(var_r), CustomError_d743df6a());
        require(!(!block.timestamp | (0x03e8 == ((block.timestamp * 0x03e8) / block.timestamp))), CustomError_d743df6a());
        require(!(uint64(var_s) < (block.timestamp * 0x03e8)), CustomError_d743df6a());
        require(uint64(var_s) - (block.timestamp * 0x03e8) > (uint64(var_s)), CustomError_d743df6a());
        require(uint64(var_s) - (block.timestamp * 0x03e8) > 0xea60, CustomError_d743df6a());
        require(bytes1(var_r) > 0x4d, CustomError_d743df6a());
        require(!(((0x0de0b6b3a7640000 * (var_r)) / 0x0de0b6b3a7640000) == (var_r) | !0x0de0b6b3a7640000), CustomError_d743df6a());
        require(!(0x0de0b6b3a7640000 * (var_r)), CustomError_d743df6a());
        require(!(0x0a ** (bytes1(var_r))), CustomError_d743df6a());
        return (0x0de0b6b3a7640000 * (var_r)) / (0x0a ** (bytes1(var_r)));
        return 0;
        require((block.timestamp * 0x03e8) - (uint64(var_s)) > (block.timestamp * 0x03e8), CustomError_d743df6a());
        require((block.timestamp * 0x03e8) - (uint64(var_s)) > (var_u), CustomError_d743df6a());
        require(((0x60 + var_w) - 0x60) < 0x20);
        require(var_x - (bytes1(var_x)));
        if (!var_w == 0x20) {
        }
        require(ret0.length > 0xffffffffffffffff);
    }
    
    /// @custom:selector    0xd52d1205
    /// @custom:signature   Unresolved_d52d1205(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    /// @param              arg3 ["uint256", "bytes32", "int256"]
    /// @param              arg4 ["uint256", "bytes32", "int256"]
    function Unresolved_d52d1205(uint256 arg0, uint256 arg1, uint256 arg2, uint256 arg3, uint256 arg4) public view {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0xa0);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg2 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg3 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(arg4 > 0xffffffffffffffff);
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(arg0 == (arg1), CustomError_06930594());
        require(!(!(arg0) == (arg1)), CustomError_06930594());
        require(!(!(arg0) == (arg1)), CustomError_06930594());
        require(!(arg0 == (arg1)), CustomError_06930594());
        require(0 < (arg0));
        require(!0 < (arg0));
        require((0 + (arg0 + 0x20)) - (address(0 + (arg0 + 0x20))));
    }
    
    /// @custom:selector    0x5d7b5ddc
    /// @custom:signature   Unresolved_5d7b5ddc(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function Unresolved_5d7b5ddc(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(storage_map_b[var_a], storage_map_h[var_a], (bytes1(storage_map_i[var_a])));
    }
    
    /// @custom:selector    0x442082fa
    /// @custom:signature   feedConfigs(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function feedConfigs(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return abi.encodePacked(uint32(storage_map_b[var_a]), storage_map_h[var_a], storage_map_i[var_a], storage_map_j[var_a], bytes1(storage_map_k[var_a]), (bytes1(storage_map_k[var_a] >> 0x08)));
    }
    
    /// @custom:selector    0xd3d92127
    /// @custom:signature   isTrustedSigner(address arg0) public view returns (bool)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function isTrustedSigner(address arg0) public view returns (bool) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        address var_a = address(arg0);
        return !(!bytes1(storage_map_b[var_a]));
    }
    
    /// @custom:selector    0xb5db2d78
    /// @custom:signature   Unresolved_b5db2d78(uint256 arg0, uint256 arg1) public payable returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    function Unresolved_b5db2d78(uint256 arg0, uint256 arg1) public payable returns (bytes memory) {
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg0 > 0xffffffffffffffff);
        require(arg0 > 0xffffffffffffffff);
        require(arg1 > 0xffffffffffffffff);
        require(!(arg1 + 0x23) < msg.data.length);
        require(arg1  > 0xffffffffffffffff);
        require((((arg1  * 0xc0) + arg1) + 0x24) > msg.data.length);
        uint256 var_a = (arg0);
        uint256 var_b = arg1 + 0x24;
        (bool success, bytes memory ret0) = address(0xacea761c27a909d4d3895128ebe6370fde2df481).verification_fee(); // staticcall
        uint256 var_e = 0;
        require(0 < var_a);
        require(!0 < var_a);
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0) > 0xffffffffffffffff);
        require((arg0 + 0x20) + ((arg0 + 0x20) + 0));
        require(0 == 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        require(!0, CustomError_8f490b6f());
        require(!((((var_e * 0) / var_e) == 0) | !var_e), CustomError_8f490b6f());
        require(msg.value < (var_e * 0), CustomError_8f490b6f());
        uint256 var_h = 0;
        require(var_h < var_a);
        require(arg1 > 0xffffffffffffffff);
        require(((var_j + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) < var_j) | ((var_j + (uint248((0x20 + (arg1 << 0x05)) + 0x1f))) > 0xffffffffffffffff));
        uint256 var_j = var_j + (uint248((0x20 + (arg1 << 0x05)) + 0x1f));
        require(arg1 > 0xffffffffffffffff);
        require(0 < ((0x20 + (arg1 << 0x05)) + 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe0));
        require(((var_j + 0x40) > 0xffffffffffffffff) | ((var_j + 0x40) < var_j));
        require(0 < (arg1 ));
        require(!0 < (arg1 ));
        require(msg.data[0 + (arg1 + 0x24)] - (address(msg.data[0 + (arg1 + 0x24)])));
        require(!(address(msg.data[0 + (arg1 + 0x24)])) > 0xffffffff);
        require(((var_j + 0x40) < var_j) | ((var_j + 0x40) > 0xffffffffffffffff));
        var_j = var_j + 0x40;
        (bool success, bytes memory ret0) = address(msg.data[0 + (arg1 + 0x24)]).decimals(); // staticcall
        require(!ret0.length);
        require(0x12 > 0x4d);
        require(((0x60 + var_m) - 0x60) < 0x20);
        require(var_b - (bytes1(var_b)));
        if (!var_m == 0x20) {
        }
        if (ret0.length > 0xffffffffffffffff) {
            return abi.encodePacked(0x20, var_j.length);
            require(ret0.length > 0xffffffffffffffff);
        }
    }
    
    /// @custom:selector    0x9efd6f72
    /// @custom:signature   getAssetDecimals(address arg0) public payable returns (uint256)
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    function getAssetDecimals(address arg0) public payable returns (uint256) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (address(arg0)));
        require(!(address(arg0)) > 0xffffffff);
        require(((var_c + 0x40) < var_c) | ((var_c + 0x40) > 0xffffffffffffffff));
        (bool success, bytes memory ret0) = address(arg0).decimals(); // staticcall
        require(!ret0.length);
        return 0x12;
        require(((0x60 + var_g) - 0x60) < 0x20);
        require(var_h - (bytes1(var_h)));
        return bytes1(var_h);
        require(!var_g == 0x20);
        return 0x12;
        require(ret0.length > 0xffffffffffffffff);
        return 0x12;
    }
    
    /// @custom:selector    0xba860033
    /// @custom:signature   getQuote(uint256 arg0, address arg1) public view returns (bytes memory)
    /// @param              arg0 ["uint256", "bytes32", "int256"]
    /// @param              arg1 ["address", "uint160", "bytes20", "int160"]
    function getQuote(uint256 arg0, address arg1) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x40);
        require(arg1 - (address(arg1)));
        require(((var_c + 0xc0) > 0xffffffffffffffff) | ((var_c + 0xc0) < var_c), CustomError_d743df6a());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        uint256 var_c = var_c + 0xc0;
        require(!(bytes1(storage_map_k[var_a] >> 0x08)), CustomError_d743df6a());
        require(((var_c + 0xa0) > 0xffffffffffffffff) | ((var_c + 0xa0) < var_c), CustomError_d743df6a());
        var_a = 0x4e487b7100000000000000000000000000000000000000000000000000000000;
        require(!(uint64(storage_map_b[var_a] >> 0x90)), CustomError_d743df6a());
        require(!(var_p), CustomError_d743df6a());
        require(!(!block.timestamp | (0x03e8 == ((block.timestamp * 0x03e8) / block.timestamp))), CustomError_d743df6a());
        require(!(uint64(var_q) < (block.timestamp * 0x03e8)), CustomError_d743df6a());
        require(uint64(var_q) - (block.timestamp * 0x03e8) > (uint64(var_q)), CustomError_d743df6a());
        require(uint64(var_q) - (block.timestamp * 0x03e8) > 0xea60, CustomError_d743df6a());
        require(bytes1(var_p) > 0x4d, CustomError_d743df6a());
        require(!(((arg0 * (var_p)) / arg0) == (var_p) | !arg0), CustomError_d743df6a());
        require(!(arg0 * (var_p)), CustomError_d743df6a());
        require(!(0x0a ** (bytes1(var_p))), CustomError_d743df6a());
        return abi.encodePacked((arg0 * (var_p)) / (0x0a ** (bytes1(var_p))), uint64(var_q));
        return abi.encodePacked(0, uint64(var_q));
        require((block.timestamp * 0x03e8) - (uint64(var_q)) > (block.timestamp * 0x03e8), CustomError_d743df6a());
        require((block.timestamp * 0x03e8) - (uint64(var_q)) > (var_t), CustomError_d743df6a());
    }
    
    /// @custom:selector    0xedb1e47a
    /// @custom:signature   Unresolved_edb1e47a(address arg0, uint256 arg1, uint256 arg2) public payable
    /// @param              arg0 ["address", "uint160", "bytes20", "int160"]
    /// @param              arg1 ["uint256", "bytes32", "int256"]
    /// @param              arg2 ["uint256", "bytes32", "int256"]
    function Unresolved_edb1e47a(address arg0, uint256 arg1, uint256 arg2) public payable {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x60);
        require(arg0 - (address(arg0)));
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(!(address(arg0)), CustomError_06930594());
        require(arg1, CustomError_06930594());
        require(arg1 > 0x0de0b6b3a7640000, CustomError_06930594());
        require(!arg2, CustomError_06930594());
        require(((var_c + 0x60) > 0xffffffffffffffff) | ((var_c + 0x60) < var_c), CustomError_06930594());
        uint256 var_c = var_c + 0x60;
        address var_a = address(arg0);
        storage_map_b[var_a] = var_c.length;
        storage_map_h[var_a] = var_h;
        storage_map_i[var_a] = (bytes1(var_i)) | (uint248(storage_map_i[var_a]));
        emit Event_7b9fca71(address(arg0), arg1, arg2);
        require(!arg1, CustomError_06930594());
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
        require(msg.sender - (address(owner)), CustomError_118cdaa7());
        require(address(arg0));
        require(!address(arg1));
        require(arg2 - 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff);
        address var_d = address(this);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_70a08231(var_d); // staticcall
        var_d = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).Unresolved_a9059cbb(var_d); // call
        require(!0, CustomError_d743df6a());
        emit RescueERC20(address(arg0), address(arg1), 0);
        require(0x20 > ret0.length);
        require(((var_f + 0x20) < var_f) | ((var_f + 0x20) > 0xffffffffffffffff));
        uint256 var_f = var_f + 0x20;
        require(((var_f + 0x20) - var_f) < 0x20);
        require(var_f.length - var_f.length, CustomError_d743df6a());
        require(!var_f.length, CustomError_d743df6a());
        emit RescueERC20(address(arg0), address(arg1), 0);
        if (0x20 > ret0.length) {
        }
        var_d = address(arg1);
        (bool success, bytes memory ret0) = address(arg0).many_msg_babbage(var_d); // call
        require(!0, CustomError_d743df6a());
        emit RescueERC20(address(arg0), address(arg1), arg2);
        if (0x20 > ret0.length) {
        }
    }
    
    /// @custom:selector    0x220225e4
    /// @custom:signature   Unresolved_220225e4(uint32 arg0) public view returns (address)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_220225e4(uint32 arg0) public view returns (address) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return address(storage_map_b[var_a]);
    }
    
    /// @custom:selector    0xc8ccca23
    /// @custom:signature   Unresolved_c8ccca23(uint32 arg0) public view returns (bytes memory)
    /// @param              arg0 ["uint32", "bytes4", "int32"]
    function Unresolved_c8ccca23(uint32 arg0) public view returns (bytes memory) {
        require(msg.value);
        require((0xfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffc + msg.data.length) < 0x20);
        require(arg0 - (uint32(arg0)));
        uint32 var_a = uint32(arg0);
        return abi.encodePacked(11, uint64(storage_map_b[var_a] >> 0x40), 11, uint64(storage_map_b[var_a] >> 0x90), storage_map_h[var_a]);
    }
}