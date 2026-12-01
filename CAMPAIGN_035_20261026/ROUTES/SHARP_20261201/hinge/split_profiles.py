"""Test the three physical book variants against every high anchor fingerprint."""
from collections import Counter,defaultdict
from fractions import Fraction
from itertools import product
from pathlib import Path
import argparse,json,sys

root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'catalogue'))
from verify_boundary import physical

def inspect(names,cutoff):
    rows=[r for name in names for r in json.loads((root/'catalogue_16_5'/'classes'/name/'verified.json').read_text())['values'] if Fraction(r['value'])>cutoff]
    family={'727/224','361/112','825/256'}
    assert Counter(r['value'] for r in rows if r['value'] in family)==Counter({k:1 for k in family})
    keys=defaultdict(set)
    hits=defaultdict(list)
    for r in rows:
        e,_=physical(r['row'])
        for a in range(1,16):
            ps=[e[v-1] for v in range(1,16) if not (a&v).bit_count()%2]
            degrees=tuple(sorted(Counter(i for p in ps for i in p).values()))
            mul=tuple(sorted(Counter(tuple(sorted(p)) for p in ps).values()))
            keys[degrees,mul].add(r['value'])
            if r['value'] in family:hits[degrees,mul].append((r['value'],a))
        if r['value'] not in family:continue
        c=6;hub0,hub1=e[c-1]
        K={0,*(t for t,p in enumerate(e,1) if p[0]==hub1)}
        assert len(K)==8 and c not in K and all(i^j in K for i,j in product(K,repeat=2))
        assert all(e[(t^c)-1][0]==hub0 for t in K-{0})
        leaf1=[e[t-1][1] for t in sorted(K-{0})]
        leaf0=[e[(t^c)-1][1] for t in sorted(K-{0})]
        split=sum(i!=j for i,j in zip(leaf1,leaf0))
        assert not {hub0,hub1}.intersection(leaf1+leaf0)
        assert (len(set(leaf1+leaf0)),split)=={'727/224':(7,0),'361/112':(6,0),'825/256':(8,1)}[r['value']]
    for key,records in sorted(hits.items()):
        assert keys[key]<=family,(key,keys[key])
        print(json.dumps(dict(degrees=key[0],multiplicities=key[1],hits=records)))

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--cutoff',type=Fraction,default=Fraction(617,192))
    ap.add_argument('names',nargs='*',default=['through-four','rank-five'])
    args=ap.parse_args()
    inspect(args.names,args.cutoff)
