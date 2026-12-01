"""Book pairs over a five-hat anchor, allowing one pair of whole leaves to coincide."""
from fractions import Fraction
from itertools import permutations,product
import argparse
import json
from collections import Counter
from pathlib import Path
import sys
from physical_book_check import price


def external_rows(row=(),fresh=0):
    if len(row)==8:
        yield row[:4],row[4:]
        return
    for x in range(-3,fresh+1):
        grown=(*row,x)
        part=grown if len(grown)<=4 else grown[4:]
        if len({-1,-2,-3,*part})>=2+len(part):
            yield from external_rows(grown,max(fresh,x+1))


def canonical(pair):
    names={}
    def rename(x):
        if x<0:
            return x
        if x not in names:
            names[x]=len(names)
        return names[x]
    return tuple(tuple(rename(x) for x in z) for z in pair)


def transforms(z,A):
    def act(b):
        row=[None]*4
        for i,x in enumerate(z):
            row[A[i]^b]=(-A[-x] if x<0 else x)
        return tuple(row)
    return [act(b) for b in range(4)]


def arrangements():
    raw=set(external_rows())
    n=len(raw)
    cases=[]
    for seed in sorted(raw):
        if seed not in raw:
            continue
        orbit=set()
        for abc in permutations(range(1,4)):
            A=(0,*abc)
            for p,q in product(transforms(seed[0],A),transforms(seed[1],A)):
                orbit.add(canonical((p,q)))
                orbit.add(canonical((q,p)))
        assert orbit<=raw
        raw-=orbit
        cases.append((seed,len(orbit)))
    assert not raw and sum(k for _,k in cases)==n
    return cases


def physical(z):
    fresh=(2,4,6,8,9,10,11,12)
    return tuple(1-2*x if x<0 else fresh[x] for x in z)


def profiles(cutoff,classes):
    root=Path(__file__).resolve().parents[1]
    sys.path.insert(0,str(root/'catalogue'))
    from verify_boundary import physical as chart
    out=[]
    for name in classes:
        for row in json.loads((root/'catalogue_16_5'/'classes'/name/'verified.json').read_text())['values']:
            if Fraction(row['value'])<=cutoff:
                continue
            edges,_=chart(row['row'])
            for a in range(1,16):
                old=[j for j in range(1,16) if not (j&a).bit_count()%2]
                if len({tuple(sorted(edges[j-1])) for j in old})!=7:
                    continue
                counts=Counter(v for j in old for v in edges[j-1])
                if sorted(counts.values())!=[2,2,2,4,4]:
                    continue
                hubs={i for i,m in counts.items() if m==4}
                c,=[j for j,pair in enumerate(edges,1) if set(pair)==hubs]
                assert c in old
                hub0,hub1=edges[c-1]
                K={0,*(j for j,pair in enumerate(edges,1) if pair[0]==hub1)}
                assert len(K)==8 and c not in K and all(t^s in K for t,s in product(K,repeat=2))
                labels=[edges[t-1][1] for t in K if t]
                assert not hubs.intersection(labels) and len(set(labels))>=6
                for t in K-{0}:
                    assert edges[(t^c)-1]==(hub0,edges[t-1][1])
                out.append(dict(group=name,normal=a,record=row['row'],value=row['value'],leaves=len(set(labels))))
    return out


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cutoff',type=Fraction,default=Fraction(825,256))
    p.add_argument('--one',type=int)
    p.add_argument('--list',action='store_true')
    p.add_argument('--profiles',nargs='+')
    p.add_argument('--start',type=int,default=0)
    p.add_argument('--min-price',type=Fraction,default=Fraction(1,2))
    args=p.parse_args()
    if args.profiles:
        print(json.dumps(profiles(args.cutoff,args.profiles),indent=2))
        return
    for n,(pair,mult) in enumerate(arrangements()):
        if n<args.start or args.one is not None and n!=args.one:
            continue
        row=dict(orbit=n,pair=pair,multiplicity=mult)
        if not args.list:
            row.update(price((),1,args.cutoff,pair_suffix=True,min_price=args.min_price,
                             leaf_pair=tuple(map(physical,pair))))
        print(json.dumps(row),flush=True)


if __name__=='__main__':
    main()
