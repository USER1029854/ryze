ERR={
"0x118cdaa7":"OwnableUnauthorizedAccount","0xe2517d3f":"AccessControlUnauthorized",
"0x60907fd1":"InvalidAuth","0x2c5211c6":"InvalidAmount","0xc1ab6dc1":"InvalidToken",
"0x35be3ac8":"InvalidConfig","0x3ee5aeb5":"Reentrancy","0xe450d38c":"ERC20InsufficientBalance",
"0x5274afe7":"SafeERC20Failed","0xf92ee8a9":"InvalidInitialization","0xd93c0665":"InvalidInitialization",
"0x949b30c2":"NotPoolRegistrar","0x6fdfe141":"OnlyRouter","0xd743df6a":"PriceOracle_InvalidAnswer",
"0x4cb3183d":"custom_4cb3183d","0xbf6beed7":"custom_bf6beed7","0x0abc123b":"custom_0abc123b",
"0x8d8399bc":"custom_8d8399bc","0xd92e233d":"custom_d92e233d","0xa86b6512":"InvalidParams(a86b6512)",
"0xd6bda275":"custom_d6bda275","0x8baa579f":"InvalidSignature","0x756688fe":"InvalidNonce",
"0x1f2a2005":"ZeroAmount","0x08c379a0":"Error(string)","0x4e487b71":"Panic",
"0xa86b6512":"InvalidParams","0x334ee9a1":"custom_334ee9a1","0xda6a56c3":"custom_da6a56c3",
}
def lbl(info):
    if not isinstance(info,str): info=str(info)
    for k,v in ERR.items():
        if k in info: return v
    return info[:64]
