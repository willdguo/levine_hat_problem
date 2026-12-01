"""Five-hat product checks when one chart splits one exterior leaf into two."""
from fractions import Fraction
from itertools import combinations,permutations,product
import argparse,json,sys
from physical_book_check import EX,price


def simple_template_rows(row=(),n=0):
    if len(row)==4:
        yield tuple((x,x) for x in row)
        return
    for x in range(-3,n+1):
        p=(*row,x)
        if len({-1,-2,-3,*p})>=2+len(p):
            yield from simple_template_rows(p,max(n,x+1))


def rename(pair):
    names={}
    def ren(x):
        if x<0:return x
        if x not in names:names[x]=len(names)
        return names[x]
    return tuple(tuple((ren(i),ren(j)) for i,j in z) for z in pair)


def raw_placements():
    simple=list(simple_template_rows())
    split=[tuple((j,4 if j==i else j) for j in range(4)) for i in range(4)]
    all_pairs=set()
    for p,q in product(split,[*simple,*split]):
        nc=max(k for ij in p for k in ij)+1
        nd=max(k for ij in q for k in ij)+1
        for k in range(min(nc,nd)+1):
            for used in combinations(range(nd),k):
                for images in permutations(range(nc),k):
                    mp=dict(zip(used,images))
                    new=iter(range(nc,nc+nd-k))
                    for j in range(nd):
                        if j not in mp:mp[j]=next(new)
                    def translate(x):
                        return x if x<0 else mp[x]
                    right=tuple((translate(i),translate(j)) for i,j in q)
                    all_pairs.add(rename((p,right)))
                    all_pairs.add(rename((right,p)))
    return all_pairs


def transform(z,A):
    def move(b):
        out=[None]*4
        for i,ij in enumerate(z):
            out[A[i]^b]=tuple(-A[-x] if x<0 else x for x in ij)
        return tuple(out)
    return [move(b) for b in range(4)]


def arrangements():
    raw=raw_placements()
    for pair in sorted(raw):
        if pair not in raw:
            continue
        orbit=set()
        for abc in permutations(range(1,4)):
            A=(0,*abc)
            for p,q in product(transform(pair[0],A),transform(pair[1],A)):
                orbit.add(rename((p,q)))
                orbit.add(rename((q,p)))
        assert orbit<=raw
        raw-=orbit
        yield pair,len(orbit)
    assert not raw


def edges_and_weights(z):
    # Three known inner leaves get hats 3,5,7. New ones are assigned consecutively
    # to the unused positive labels, without colliding with either known hub.
    fresh=(2,4,6,8,9,10,11,12,13,14)
    def hat(k):return (1-2*k) if k<0 else fresh[k]
    slots=(z[0],(-1,-1),z[1],(-2,-2),z[2],(-3,-3),z[3])
    split=any(i!=j for i,j in z)
    es=[];ws=[]
    for i,j in slots:
        es.extend(((1,hat(i)),(0,hat(j))))
        w=14 if i!=j else 7 if split else 8
        ws.extend((w,w))
    return es,ws


def split_interior(cutoff):
    from identified_only import cases
    physical={v:i+6 for i,v in enumerate((*EX,9,10,11,12))}
    def edge_row(outer):
        a,b,c,d=(physical[v] for v in outer)
        slots=((a,a),(2,2),(b,b),(3,3),(c,c),(4,5),(d,d))
        return [(h,i) for left,right in slots for h,i in ((1,left),(0,right))]
    weights=[w for t in range(7) for w in ((14,14) if t==5 else (7,7))]
    for n,(a,unused,m,p) in enumerate(cases()):
        if a!=1:continue
        out=price((),1,cutoff,edge_pair=(edge_row(EX),edge_row(p)),edge_weights=(weights,weights),pair_suffix=True)
        print(json.dumps(dict(orbit=n,multiplicity=m,layout=p,**out)),flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--cutoff',type=Fraction,default=Fraction(103,32))
    ap.add_argument('--list',action='store_true')
    ap.add_argument('--interior',action='store_true')
    ap.add_argument('--start',type=int,default=0)
    ap.add_argument('--end',type=int)
    args=ap.parse_args()
    if args.interior:
        split_interior(args.cutoff)
        sys.exit(0)
    for n,(pair,num) in enumerate(arrangements()):
        if n<args.start:continue
        if args.end is not None and n>=args.end:break
        row=dict(orbit=n,multiplicity=num,pair=pair)
        if not args.list:
            es,ws=zip(*(edges_and_weights(z) for z in pair))
            row.update(price((),1,args.cutoff,edge_pair=es,edge_weights=ws,pair_suffix=True))
        print(json.dumps(row),flush=True)
