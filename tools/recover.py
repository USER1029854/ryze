#!/usr/bin/env python3
"""Recover function interface from unverified bytecode via evmole + signature DB."""
import sys, json, time
sys.path.insert(0, "tools")
import chain as c
import evmole, requests

_sig_cache = {}
def resolve_selectors(selectors):
    """Resolve 4-byte selectors to signatures via openchain then 4byte."""
    out = {}
    todo = [s for s in selectors if s not in _sig_cache]
    # openchain batch
    if todo:
        try:
            q = "&".join(f"function=0x{s}" for s in todo)
            r = requests.get(f"https://api.openchain.xyz/signature-database/v1/lookup?{q}", timeout=25)
            if r.status_code==200 and r.text.strip().startswith("{"):
                fn = r.json().get("result",{}).get("function",{})
                for s in todo:
                    m = fn.get("0x"+s) or []
                    if m: _sig_cache[s] = m[0]["name"]
        except Exception as e:
            pass
    for s in selectors:
        out[s] = _sig_cache.get(s)
    return out

def recover(addr, label=""):
    code = c.get_code(addr)
    print(f"\n{'='*70}\n{addr}  {label}\n  bytecode: {(len(code)-2)//2} bytes")
    try:
        info = evmole.contract_info(bytes.fromhex(code[2:]), selectors=True, arguments=True, state_mutability=True)
        funcs = info.functions or []
    except Exception as e:
        print("  evmole err:", e); return {}
    sels = [f.selector for f in funcs]
    names = resolve_selectors(sels)
    result = {}
    print(f"  {len(funcs)} functions:")
    for f in sorted(funcs, key=lambda x:x.selector):
        nm = names.get(f.selector)
        args = getattr(f,'arguments',None)
        sm = getattr(f,'state_mutability',None)
        disp = nm if nm else f"?({args})"
        print(f"    0x{f.selector}  [{sm or '?':<10}]  {disp}")
        result[f.selector] = {"name":nm, "args":args, "mut":sm}
    return result

if __name__ == "__main__":
    nodes = {
      "0x40F3DAaE59BfE03f9Fb019Bb089Bb0C381DE27Cf":"POOL (target)",
      "0xdf97b25a935eb72378e0c2d4dc15955ece612b49":"FACTORY (create entrypoint)",
      "0xCa9a66Ab8E6cf6CBfc60dE98b3E2588fa1B713C3":"CREATOR (deployed pool)",
      "0xae9fe22cad4f3d9012d38c69a22675e0e4ed9757":"ORACLE/MANAGER (create arg)",
      "0x552338adae47906FBE6DB76Bc8CC776958EF5621":"REGISTRY (log ref)",
    }
    allres = {}
    for a,l in nodes.items():
        allres[a] = {"label":l, "funcs":recover(a,l)}
    with open("scratchpad/recovered_selectors.json","w") as f:
        json.dump(allres, f, indent=2)
    print("\n\nsaved scratchpad/recovered_selectors.json")
