#!/usr/bin/env python3
"""Shared helpers for Base chain queries (RPC + Etherscan V2 + Blockscout)."""
import json, time, sys, urllib.parse
import requests

BASE_RPC = "https://mainnet.base.org"
BASE_RPC_FALLBACKS = ["https://base.llamarpc.com", "https://base-rpc.publicnode.com", "https://1rpc.io/base"]
ETHERSCAN = "https://api.etherscan.io/v2/api"
ES_KEY = "R6PYYNEX4CNFAXX4YX3K8W4NXSBGGG4QGJ"
BLOCKSCOUT = "https://base.blockscout.com/api"
BLOCKSCOUT_V2 = "https://base.blockscout.com/api/v2"
CHAINID = 8453

_session = requests.Session()

def rpc(method, params, rpc_url=None, _tries=0):
    urls = [rpc_url] if rpc_url else [BASE_RPC] + BASE_RPC_FALLBACKS
    last = None
    for u in urls:
        try:
            r = _session.post(u, json={"jsonrpc":"2.0","method":method,"params":params,"id":1}, timeout=30)
            j = r.json()
            if "result" in j:
                return j["result"]
            last = j.get("error", j)
        except Exception as e:
            last = str(e)
        time.sleep(0.3)
    raise RuntimeError(f"RPC {method} failed: {last}")

def eth_call(to, data, block="latest", frm=None):
    call = {"to": to, "data": data}
    if frm: call["from"] = frm
    return rpc("eth_call", [call, block])

def get_code(addr, block="latest"):
    return rpc("eth_getCode", [addr, block])

def get_storage(addr, slot, block="latest"):
    if isinstance(slot, int): slot = hex(slot)
    return rpc("eth_getStorageAt", [addr, slot, block])

def get_balance(addr, block="latest"):
    return int(rpc("eth_getBalance", [addr, block]), 16)

def block_number():
    return int(rpc("eth_blockNumber", []), 16)

def get_logs(params):
    return rpc("eth_getLogs", [params])

def get_tx(txhash):
    return rpc("eth_getTransactionByHash", [txhash])

def get_tx_receipt(txhash):
    return rpc("eth_getTransactionReceipt", [txhash])

# --- Etherscan V2 (module=contract works on Base free tier) ---
def es_get(params):
    params = dict(params); params["apikey"] = ES_KEY; params["chainid"] = CHAINID
    r = _session.get(ETHERSCAN, params=params, timeout=30)
    return r.json()

def es_source(addr):
    return es_get({"module":"contract","action":"getsourcecode","address":addr})

def es_abi(addr):
    return es_get({"module":"contract","action":"getabi","address":addr})

# --- Blockscout ---
def bs_get(path, params=None):
    r = _session.get(BLOCKSCOUT + path, params=params or {}, timeout=30)
    return r.json()

def bs_v2(path, params=None):
    r = _session.get(BLOCKSCOUT_V2 + path, params=params or {}, timeout=30)
    return r.json()

def bs_source(addr):
    return bs_get("", {"module":"contract","action":"getsourcecode","address":addr})

def bs_creation(addr):
    return bs_v2(f"/smart-contracts/{addr}")

def bs_addr(addr):
    return bs_v2(f"/addresses/{addr}")

def bs_token_balances(addr):
    return bs_v2(f"/addresses/{addr}/token-balances")

# --- ABI-ish helpers ---
from eth_utils import keccak, to_checksum_address

def selector(sig):
    return "0x" + keccak(text=sig)[:4].hex()

def topic(sig):
    return "0x" + keccak(text=sig).hex()

def addr_from_word(word):
    """Extract an address from a 32-byte hex word (last 20 bytes)."""
    w = word[2:] if word.startswith("0x") else word
    w = w.rjust(64, "0")
    return to_checksum_address("0x" + w[-40:])

def call_addr(to, sig, args_data="", frm=None):
    """Call a no-arg (or pre-encoded) fn returning an address."""
    data = selector(sig) + (args_data[2:] if args_data.startswith("0x") else args_data)
    res = eth_call(to, data, frm=frm)
    if res in ("0x", "0x0", None) or len(res) < 66: return None
    return addr_from_word(res)

def call_uint(to, sig, args_data=""):
    data = selector(sig) + (args_data[2:] if args_data.startswith("0x") else args_data)
    res = eth_call(to, data)
    if res in ("0x", "0x0", None) or res == "": return None
    return int(res, 16)

def call_raw(to, sig, args_data="", frm=None):
    data = selector(sig) + (args_data[2:] if args_data.startswith("0x") else args_data)
    return eth_call(to, data, frm=frm)

if __name__ == "__main__":
    print("block:", block_number())
    print("selector transfer:", selector("transfer(address,uint256)"))
