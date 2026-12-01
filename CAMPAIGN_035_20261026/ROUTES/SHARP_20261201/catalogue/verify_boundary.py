"""Check minimax values of the 52 records priced in the Nov 28 physical extensions."""
from collections import Counter
from fractions import Fraction
from itertools import product
import json
import os
from pathlib import Path
import subprocess
import sys

HERE = Path(__file__).resolve().parent
PIN = "5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4"
BANK = "research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments/catalogue_prices.json"
CHARS = [[1 - 2 * ((v & r).bit_count() % 2) for v in range(1,16)] for r in range(16)]
EXTERIORS = [[v for v in range(15) if char[v] < 0] for char in CHARS[1:]]

def bank():
    return json.loads(subprocess.check_output(["git", "show", f"{PIN}:{BANK}"], cwd=os.environ.get("LEVINE_PINNED_REPO",HERE)))

def physical(record):
    o, _, half, *stars = map(int, record.split())
    free = [11,9,8,7,5,4,3,2,1,0]
    mask = sum(((o >> j) & 1) << k for j, k in enumerate(free))
    pairs = []
    for v in range(15):
        i,j = [a for a,s in enumerate(stars) if s & (1<<v)]
        pairs.append((j,i) if mask & (1<<v) else (i,j))
    assert (1 << len(stars)) == 2 * half
    return pairs, len(stars)

def cuts(record):
    pairs,n = physical(record)
    return [[(x[i]-x[j])//2 for i,j in pairs] for x in product((-1,1),repeat=n)]

def check(c):
    rows = cuts(c["record"])
    norms = c["normals"]
    decoders = c["decoder"]
    den = c["denominator"]
    assert type(den) is int and den>0 and len(rows)==len(decoders)
    assert len(norms)==15 and all(type(n) is int and n>=0 for n in norms) and sum(norms)>0
    weights = [sum(n for n,H in zip(norms,EXTERIORS) if j in H) for j in range(15)]
    scores = [0]*15
    upper = 0
    weighted = [[w*s for w,s in zip(weights,char)] for char in CHARS]
    for cut,decoder in zip(rows,decoders):
        assert sum(t for _,t in decoder)==den and all(type(t) is int and t>0 and type(r) is int and 0<=r<16 for r,t in decoder)
        upper += max(sum(z*b for z,b in zip(cut,word)) for word in weighted)
        for r,t in decoder:
            for j in range(15):
                scores[j] += t*cut[j]*CHARS[r][j]
    upper = Fraction(upper,len(rows)*sum(norms))
    lower = min(Fraction(sum(scores[j] for j in H),len(rows)*den) for H in EXTERIORS)
    return lower,upper

def main():
    data = json.loads((HERE / "boundary_prices.json").read_text())
    old = bank()
    assert len(old)==len(data)==52
    hist = Counter()
    for c, orig in zip(data, old):
        assert c["record"]==orig["record"]
        lo,hi = check(c)
        assert lo==hi==Fraction(c["value"])
        hist[str(hi)] += 1
    print(dict(hist))
if __name__=="__main__":
    main()
