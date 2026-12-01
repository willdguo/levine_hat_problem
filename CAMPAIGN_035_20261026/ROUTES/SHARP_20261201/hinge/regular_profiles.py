"""Map the surviving raw representatives to regular books and compare their formal interiors."""
from collections import Counter,defaultdict
from fractions import Fraction
from itertools import combinations,product
from pathlib import Path
import json,sys
from all_books import NAMES,VALUES,prototype,permute,linear_group,price_data

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'catalogue'))
from verify_boundary import physical
K=(1,4,5,8,9,12,13)
L=Fraction(16,5)


def oriented_key(edges):
    vertices=dict.fromkeys(v for p in edges for v in p)
    code={v:i for i,v in enumerate(vertices)}
    return tuple(tuple(code[v] for v in p) for p in edges)


def old_key(edges,a,group):
    old=[t for t in range(1,16) if not (t&a).bit_count()%2]
    x,y,z=next((x,y,z) for x,y,z in combinations(old,3) if x^y!=z)
    order=(0,x,y,x^y,z,z^x,z^y,x^y^z)
    def stars(A):
        hats={}
        for i in range(1,8):
            for v in edges[order[A[i]]-1]:
                hats[v]=hats.get(v,0)|(1<<i)
        return tuple(sorted(hats.values()))
    return min(map(stars,group))


def verify():
    group=linear_group(); models={}
    for name,value in zip(NAMES,VALUES):
        for A in group:
            C=permute(prototype(name),A)
            es,_=price_data(C)
            models[oriented_key([*es,(C[0],C[1])])]=(name,value)
    removed=json.loads((ROOT/'low_anchor'/'certificates.verified.json').read_text())['verified']
    assert all(Fraction(x)<=L for x in removed.values())
    rows=[r for s in ('through-four','rank-five') for r in json.loads((ROOT/'catalogue_16_5'/'classes'/s/'verified.json').read_text())['values'] if Fraction(r['value'])>L and r['key'] not in removed]
    regular={}; other={}; collisions=defaultdict(list)
    for r in rows:
        e,n=physical(r['row'])
        if sum(c==4 for c in Counter(tuple(sorted(p)) for p in e).values())==3:continue
        eg=[e[v-1] for t in K for v in (t,t^6)]+[e[5]]
        ref=models.get(oriented_key(eg))
        if ref:
            name,value=ref
            assert name not in regular and value==r['value']
            regular[name]=(r['row'],[old_key(e,a,group) for a in range(1,16)])
        else:
            other[r['key']]=(r['value'],[old_key(e,a,group) for a in range(1,16)])
    assert set(regular)==set(NAMES) and len(other)==4
    bkeys=set(k for _,ks in regular.values() for k in ks)
    for key,(value,ks) in other.items():
        for a,k in enumerate(ks,1):
            if k not in bkeys:continue
            mates={n:[i for i,v in enumerate(z,1) if v==k] for n,(_,z) in regular.items() if k in z}
            collisions[key].append(dict(value=value,normal=a,regular_normals=mates))
    print(json.dumps(dict(regular_rows={k:p for k,(p,_) in regular.items()},other_raw_keys=list(other),regular_formal_bins=len(bkeys),collisions=collisions),indent=2))


if __name__=='__main__':verify()
