#!/usr/bin/env python3
"""Simulate state-changing calls from arbitrary senders via eth_call; decode reverts."""
import sys; sys.path.insert(0,"tools")
import chain as c
from eth_utils import keccak, to_checksum_address

def enc_addr(a): return a.lower().replace("0x","").rjust(64,"0")
def enc_uint(x): return ("%064x"%x)

def decode_revert(err):
    """err is the RPC error dict or string; try to extract revert data."""
    data=None
    if isinstance(err,dict):
        # some nodes put revert data in err['data']
        data = err.get("data")
        msg = err.get("message","")
    else:
        msg=str(err)
    s = f"revert: {msg}"
    if isinstance(data,str) and data.startswith("0x") and len(data)>=10:
        sel=data[:10]
        if sel=="0x08c379a0":  # Error(string)
            try:
                strlen=int(data[10+64:10+128],16)
                txt=bytes.fromhex(data[10+128:10+128+strlen*2]).decode("utf8","replace")
                s=f"revert Error(\"{txt}\")"
            except: s=f"revert (Error decode fail) {data[:80]}"
        elif sel=="0x4e487b71":
            s=f"revert Panic(0x{data[-2:]})"
        else:
            s=f"revert custom {sel}"
    return s

def sim(to, selector, argenc="", frm="0x1111111111111111111111111111111111111111", value=0, overrides=None):
    data = selector + argenc
    call={"to":to,"data":data,"from":frm}
    if value: call["value"]=hex(value)
    params=[call,"latest"]
    if overrides: params.append(overrides)
    try:
        res=c.rpc("eth_call",params)
        return ("OK", res)
    except RuntimeError as e:
        # extract dict from the message
        import re,ast
        m=re.search(r"\{.*\}", str(e))
        errd=None
        if m:
            try: errd=ast.literal_eval(m.group(0))
            except: errd=str(e)
        return ("REVERT", decode_revert(errd if errd else str(e)))

if __name__=="__main__":
    POOL="0x40F3DAaE59BfE03f9Fb019Bb089Bb0C381DE27Cf"
    OWNER="0x0A2C3a5b964658EAC71819778A9429F1dd3071C2"
    RAND ="0x1111111111111111111111111111111111111111"
    D2,D3,D4="0x2222222222222222222222222222222222222222","0x3333333333333333333333333333333333333333","0x4444444444444444444444444444444444444444"

    tests = [
      ("updateAddresses(address,address,address)","0x334c1439", enc_addr(D2)+enc_addr(D3)+enc_addr(D4)),
      ("updateFees(uint256,uint256)","0x6db79437", enc_uint(1)+enc_uint(1)),
      ("transferOwnership(address)","0xf2fde38b", enc_addr(D2)),
      ("renounceOwnership()","0x715018a6", ""),
      ("initialize(uint256[],address)","0xcba0ae93", enc_uint(0x40)+enc_addr(D2)+enc_uint(0)),
      ("burnLPTokens(uint256)","0x0a0a4189", enc_uint(1)),
    ]
    for frm,lbl in [(RAND,"UNPRIVILEGED"),(OWNER,"OWNER")]:
        print(f"\n########## from {lbl} ({frm}) ##########")
        for name,sel,args in tests:
            st,info=sim(POOL,sel,args,frm=frm)
            print(f"  {name:42} -> {st}  {info[:90]}")
