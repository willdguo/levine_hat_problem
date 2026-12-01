"""The remaining anchors of the eight-hat book with one whole leaf identified."""
from itertools import permutations,product
from fractions import Fraction
from collections import defaultdict,Counter
from pathlib import Path
import argparse,json,sys
from physical_book_check import EX,layouts,price


def cases():
    # At a six-leaf chart with a repetition among the three inner leaves,
    # slots 1 and 2 of the inner plane coincide and its third slot is fixed.
    groups=defaultdict(list)
    for p in layouts():
        pairs=[(EX.index(k),j) for j,k in enumerate(p) if k in EX]
        keys=[]
        for A in ((0,1,2,3),(0,2,1,3)):
            for u,v in product(range(4),repeat=2):
                keys.append(tuple(sorted((A[i]^u,A[j]^v) for i,j in pairs)))
        groups[min(keys)].append(p)
    def edges(ls,hub):
        return [(h,j) for j in ls for h in (1,hub)]
    def outer(p):
        return (p[0],3,p[1],3,p[2],7,p[3])
    for group in groups.values():
        yield 1,(edges(outer(EX),0),edges(outer(group[0]),0)),len(group),group[0]
    base=[2,2,4,5,6,7,8]
    for other in (0,9):
        yield 2,(edges(base,0),edges(base,other)),1,(other,)
    # Seven leaves of a two-star anchor. The even nonzero slots form its plane.
    for i,j in ((2,4),(1,3),(1,2)):
        ls=list(range(2,9));ls[j-1]=ls[i-1]
        yield 3,(edges(ls,0),edges(ls,0)),1,(i,j)


def verify_profiles(classes,cutoff):
    root=Path(__file__).resolve().parents[1]
    sys.path.insert(0,str(root/'catalogue'))
    from verify_boundary import physical
    allrows=[row for name in classes for row in json.loads((root/'catalogue_16_5'/'classes'/name/'verified.json').read_text())['values'] if Fraction(row['value'])>cutoff]
    merged,=[r for r in allrows if r['value']=='361/112']
    def profiles(row):
        edges,_=physical(row['row'])
        for a in range(1,16):
            old=[edges[j-1] for j in range(1,16) if not (j&a).bit_count()%2]
            yield tuple(sorted(Counter(v for p in old for v in p).values())),tuple(sorted(Counter(tuple(sorted(p)) for p in old).values()))
    mp=list(profiles(merged))
    seen=defaultdict(set)
    for row in allrows:
        for key in profiles(row):
            if key in mp:
                seen[key].add(row['value'])
    edges,_=physical(merged['row'])
    c=6;hub0,hub1=edges[c-1]
    K={0,*(j for j,p in enumerate(edges,1) if p[0]==hub1)}
    assert len(K)==8 and c not in K and all(i^j in K for i,j in product(K,repeat=2))
    for t in K-{0}:
        assert edges[(t^c)-1]==(hub0,edges[t-1][1])
    assert sorted(Counter(edges[t-1][1] for t in K-{0}).values())==[1,1,1,1,1,2]
    for key in sorted(seen):
        values=sorted(seen[key])
        if key[0]==(2,2,2,4,4):
            assert values==['361/112','727/224']
        else:
            assert values==['361/112']
        print(json.dumps(dict(degree=key[0],multiplicities=key[1],normals=[i+1 for i,p in enumerate(mp) if p==key],classes=values)))


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--cutoff',type=Fraction,default=Fraction(825,256))
    ap.add_argument('--profiles',nargs='+')
    args=ap.parse_args()
    if args.profiles:
        verify_profiles(args.profiles,args.cutoff)
    else:
        for n,(a,edges,m,p) in enumerate(cases()):
            ans=price((),a,args.cutoff,pair_suffix=True,edge_pair=edges)
            print(json.dumps(dict(orbit=n,normal=a,multiplicity=m,layout=p,**ans)),flush=True)
