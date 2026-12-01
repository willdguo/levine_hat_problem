"""Export the matched raw charts with explicit equivalences to the complete bank roster."""
import json
from itertools import permutations,product
from pathlib import Path
import pairs as P

def all_basis4():
    for a,b,c in permutations(range(1,16),3):
        if c==a^b:continue
        h=[a,b,a^b,c,a^c,b^c,a^b^c]
        for d in range(1,16):
            if d not in h:yield [*h,d,*(v^d for v in h)]

def equivalence(goal,source):
    S=P.stars(goal);sig=sorted(S.values())
    for bs in all_basis4():
        edges=[source[j-1] for j in bs];T=P.stars(edges)
        if sorted(T.values())!=sig:continue
        options=[(tuple(i for i,s in T.items() if s==v),tuple(i for i,s in S.items() if s==v)) for v in set(sig)]
        for choice in product(*(permutations(c) for _,c in options)):
            ren={i:j for (ids,_),js in zip(options,choice) for i,j in zip(ids,js)}
            e=[tuple(ren[s] for s in z) for z in edges]
            assert all(set(x)==set(y) for x,y in zip(e,goal))
            for shift in range(16):
                for b in (0,1):
                    if all((b ^ P.seed.dot(i,shift)) == (x!=tuple(y)) for i,(x,y) in enumerate(zip(e,goal),1)):
                        return dict(basis=[bs[j-1] for j in (1,2,4,8)],hats=[ren[j] for j in range(len(ren))],b=b,shift=shift)
    raise ValueError('charts do not match')
def main():
    g=P.charts()
    catalogue=P.partition.all_charts()
    excluded=P.read(P.ROOT/'sharp_partition/partition.json')['point_exclusions']
    raw={k:[v['row'],v['raw'],v['family']] for k,v in catalogue.items()}
    pr={}
    for k,(e,n,c) in g.items():
        proof=equivalence(catalogue[k]['edges'],e)
        pr[k]=dict(edges=e,weights=n,value=str(c),equivalence=proof)
    out=P.ROOT/'RELEASE_SHARP_BUILD/contributions/root/seven/models.json'
    out.write_text(json.dumps(dict(catalogue=raw,point_exclusions=excluded,priced=pr),sort_keys=True,separators=(',',':'))+'\n')
if __name__=='__main__':main()
