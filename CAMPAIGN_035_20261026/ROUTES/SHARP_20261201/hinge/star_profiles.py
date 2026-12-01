"""Check which certified physical high classes have a seven-leaf anchor star."""
from collections import Counter
from fractions import Fraction
from pathlib import Path
import json
import sys
import argparse

ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'catalogue'))
from verify_boundary import physical


def profiles(names,two=False):
    found=[]
    for name in names:
        data=json.loads((ROOT/'catalogue_16_5'/'classes'/name/'verified.json').read_text())
        for row in data['values']:
            if Fraction(row['value'])<=Fraction(16,5):
                continue
            edges,_=physical(row['row'])
            for a in range(1,16):
                old=[j for j in range(1,16) if not (j&a).bit_count()%2]
                if len({tuple(sorted(edges[j-1])) for j in old})!=7:
                    continue
                if two:
                    degrees=Counter(k for j in old for k in edges[j-1])
                    if sorted(degrees.values())!=[1]*7+[3,4]:
                        continue
                    h,=[v for v,d in degrees.items() if d==3]
                    hub,=[v for v,d in degrees.items() if d==4]
                    assert all(edges[j-1][0] in (h,hub) and edges[j-1][1] not in (h,hub) for j in old)
                    x,y,z=[j for j in old if edges[j-1][0]==h]
                    assert x^y==z
                    c,=[j for j in range(1,16) if set(edges[j-1])=={h,hub}]
                    assert c not in old
                    assert all({edges[(j^c)-1][0],edges[j-1][0]}=={h,hub} for j in old)
                else:
                    common=set.intersection(*(set(edges[j-1]) for j in old))
                    if not common:
                        continue
                    h,=common
                    assert all(edges[j-1][0]==h for j in old)
                    c,=[j for j in range(1,16) if j not in old and h in edges[j-1]]
                    hub,centre=edges[c-1]
                    assert centre==h and all(edges[(j^c)-1][0]==hub for j in old)
                old_leaves={j:edges[j-1][1] for j in old}
                assert hub not in old_leaves.values() and h not in old_leaves.values()
                ex=[(j,edges[(j^c)-1][1]) for j in old if edges[(j^c)-1][1]!=old_leaves[j]]
                assert len(ex)<=1
                kind='book'
                if ex:
                    assert ex[0][1] not in (h,hub)
                    kind='fold' if ex[0][1] in old_leaves.values() else 'split'
                found.append(dict(rank=name,value=row['value'],record=row['row'],normal=a,hub_position=c,kind=kind))
    return found


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('names',nargs='*',default=['through-four','rank-five'])
    ap.add_argument('--two',action='store_true')
    args=ap.parse_args()
    result=profiles(args.names,args.two)
    print(json.dumps(result,indent=2))
