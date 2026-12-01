"""All two-chart placements over a common seven-leaf physical anchor star."""
from fractions import Fraction
from itertools import combinations_with_replacement, permutations
import argparse
import json

from physical_book_check import price


def linear_maps():
    for a,b,c in permutations(range(1,8),3):
        if c==a^b:
            continue
        yield (0,a,b,a^b,c,a^c,b^c,a^b^c)


def outside_partitions(length):
    def visit(row):
        if len(row)==length:
            yield row
            return
        for i in range(max(row,default=-1)+2):
            yield from visit((*row,i))
    return visit(())


def canonical_outside(charts):
    names={}
    def rename(x):
        if x<0:
            return -1
        if x not in names:
            names[x]=len(names)
        return names[x]
    return tuple((i,j,rename(h),rename(k)) for i,j,h,k in charts)


def arrangements(normal=2):
    # A template (0,0) uses all old leaves. (i,0) replaces position i
    # by a fresh leaf and (i,j), i != j, replaces it by old leaf j.
    templates=[(0,0),*((i,j) for i in range(1,8) for j in range(8) if i!=j)]
    linear=list(linear_maps())
    assert len(linear)==168
    if normal==3:
        linear=[A for A in linear if all(A[i]%2==0 for i in (2,4,6))]
        assert len(linear)==24
    cases={}
    for (i,j),(u,v) in combinations_with_replacement(templates,2):
        left=bool(i and not j)
        right=bool(u and not v)
        forms=[]
        for A in linear:
            forms.append(((A[i],A[j]),(A[u],A[v])))
        for p in outside_partitions(2+left+right):
            if normal==3 and p[0]!=p[1]:
                continue
            k=p[2] if left else -1
            m=p[2+left] if right else -1
            if k==p[0] or m==p[1]:
                continue
            def keys():
                for (t,w),(s,z) in forms:
                    pair=((t,w,p[0],k),(s,z,p[1],m))
                    yield canonical_outside(pair)
                    yield canonical_outside(pair[::-1])
            key=min(keys())
            cases[key]=cases.get(key,0)+1
    return dict(sorted(cases.items()))


def physical_chart(chart):
    i,j,h,k=chart
    outside=lambda n: 0 if n==0 else 8+n
    ext=list(range(2,9))
    if i:
        ext[i-1]=1+j if j else outside(k)
    return outside(h),tuple(ext)


def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--one',type=int)
    parser.add_argument('--normal',type=int,choices=(2,3),default=2)
    parser.add_argument('--list',action='store_true')
    parser.add_argument('--cutoff',type=Fraction,default=Fraction(16,5))
    parser.add_argument('--min-price',type=Fraction,default=Fraction(1,2))
    args=parser.parse_args()
    for n,(charts,num) in enumerate(arrangements(args.normal).items()):
        if args.one is not None and n!=args.one:
            continue
        rec=dict(orbit=n,pair=charts,multiplicity=num)
        if not args.list:
            pair=tuple(map(physical_chart,charts))
            rec.update(price((),args.normal,args.cutoff,pair_suffix=True,min_price=args.min_price,star_pair=pair))
        print(json.dumps(rec),flush=True)


if __name__=='__main__':
    main()
