"""Propose rank-five page masks. All returned values are checked by Lean."""
from functools import lru_cache
from pathlib import Path
import re,ast
from functools import reduce
from operator import or_,xor
N=65536
ALL=(1<<N)-1

def union(xs):
    return reduce(or_,xs,0)

@lru_cache(maxsize=16)
def low(s):
    """Four low bits of the character with syndrome s, in address order."""
    return bytes(reduce(xor,[(x>>(4*j))&15 for j in range(4) if s>>j&1],0)
                 for x in range(N))

@lru_cache(maxsize=512)
def spectrum(mass,table):
    f=[16*mass-5*((table>>(32*j))&0xffffffff) for j in range(512)]
    for i in range(9):
        k=1<<i
        for j in range(0,512,2*k):
            for a in range(j,j+k):
                b=a+k
                f[a],f[b]=f[a]+f[b],f[a]-f[b]
    if min(f)<-(1<<27) or max(f)>=(1<<27):
        raise ValueError('coefficient out of range')
    return f

def paid(y,certificate):
    mass,table=certificate
    f=spectrum(mass,table)
    words=0
    for s in range(16):
        high=256*((s&y).bit_count()&1)
        col=[f[high+(16*j)+s]+(1<<27) for j in range(16)]
        lane=bytearray(4*N)
        for b in range(4):
            lane[b::4]=low(s).translate(bytes((z>>(8*b))&255 for z in col)+bytes(240))
        words+=int.from_bytes(lane,'little')
    # Compress bit 31 of each 32-bit lane in address order.
    v=words.to_bytes(4*N,'little')[3::4]
    out=bytearray(N//8)
    for i in range(8):
        sel=v[i::8].translate(bytes(128)+bytes([1<<i])*128)
        out=bytearray((int.from_bytes(out,'little')|int.from_bytes(sel,'little')).to_bytes(N//8,'little'))
    return int.from_bytes(out,'little')

def certificates(text):
    normal=[]
    stars=[]
    for line in text.splitlines():
        m=re.fullmatch(r'  ⟨(0x[\da-f]+), (0x[\da-f]+)⟩.*',line)
        if m:
            weights=int(m[1],16)
            normal.append((sum((weights>>(16*i))&65535 for i in range(15)),int(m[2],16)))
        m=re.fullmatch(r'  ⟨4, ⟨⟨[^⟩]+⟩, ⟨80, (0x[\da-f]+)⟩⟩⟩.*',line)
        if m:stars.append((80,int(m[1],16)))
    return normal+stars

@lru_cache(maxsize=1)
def holes():
    rows=Path('Levine/LocalDoubleRosterSparse.lean').read_text()
    return ast.literal_eval('['+rows.split('private def rows : List (List (Fin 16)) := [',1)[1].split(']]',1)[0]+']]')

@lru_cache(maxsize=16)
def coordinate(j):
    stride=1<<j
    return (ALL//((1<<stride)+1))<<stride

def columns(base,y):
    v=[]
    for s,a in enumerate(base,1):
        row=[]
        for j in range(4):
            vj=ALL if a>>j&1 else 0
            for b in range(4):
                if s>>b&1:vj^=coordinate(4*b+j)
            row.append(vj)
        row.append(ALL if (a>>4)^(y&s).bit_count()&1 else 0)
        v.append(row)
    return v

def loops(v):
    return union((ALL^union(row)) for row in v)

def reject(v,p):
    e,h=p
    u=[4 if a==h else a for a in range(4)]
    avoid=[0]*16
    for row in v:
        projected=[row[a]^(row[h]&v[e][a]) for a in u]
        values=[ALL]
        for b in projected:values=[x&(ALL^b) for x in values]+[x&b for x in values]
        for i,x in enumerate(values):avoid[i]|=x
    ok=union(ALL^union(avoid[k] for k in xs) for xs in holes())
    return v[e][h]&(ALL^ok)

def basis(text):
    return ast.literal_eval(text.split('def columns : LocalDoubleCut.Full.Table 5 20 := ⟨!',1)[1].split(', ![',1)[0])
