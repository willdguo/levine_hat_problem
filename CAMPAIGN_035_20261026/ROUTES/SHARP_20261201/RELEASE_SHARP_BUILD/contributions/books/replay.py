"""Replay the six raw models, the common-anchor orbit counts, and all paired losses."""
from collections import Counter
from fractions import Fraction
from hashlib import sha256
from itertools import combinations,product
from math import comb,factorial
from pathlib import Path
import argparse,json,subprocess,sys
import all_books as g

ROOT=Path(__file__).resolve().parent


def physical(row):
    order,_,half,*stars=map(int,row.split())
    free=(11,9,8,7,5,4,3,2,1,0)
    mask=sum(((order>>i)&1)<<j for i,j in enumerate(free))
    pairs=[]
    for t in range(15):
        i,j=[k for k,z in enumerate(stars) if z&(1<<t)]
        pairs.append((j,i) if mask&(1<<t) else (i,j))
    assert half*2==1<<len(stars)
    return pairs


def oriented(edges):
    labels={c:i for i,c in enumerate(dict.fromkeys(v for p in edges for v in p))}
    return tuple((labels[i],labels[j]) for i,j in edges)


def old_key(edges,a,group):
    old=[t for t in range(1,16) if not (t&a).bit_count()%2]
    x,y,z=next((x,y,z) for x,y,z in combinations(old,3) if x^y!=z)
    order=(0,x,y,x^y,z,x^z,y^z,x^y^z)
    def stars(A):
        hats={}
        for i in range(1,8):
            for v in edges[order[A[i]]-1]:
                hats[v]=hats.get(v,0)|(1<<i)
        return tuple(sorted(hats.values()))
    return min(map(stars,group))


def check_models():
    group=g.linear_group()
    K=(1,4,5,8,9,12,13)
    models={}
    for name,value in zip(g.NAMES,g.VALUES):
        for A in group:
            C=g.permute(g.prototype(name),A)
            es,_=g.price_data(C)
            models[oriented([*es,(C[0],C[1])])]=(name,value)
    raw=json.loads((ROOT/'roster.json').read_text())
    regular={};others={}
    for r in raw:
        es=physical(r['row'])
        order=[es[v-1] for t in K for v in (t,t^6)]+[es[5]]
        hit=models.get(oriented(order))
        sig=[old_key(es,a,group) for a in range(1,16)]
        if r['name'] is None:
            assert hit is None
            others[r['key']]=sig
        else:
            assert hit==(r['name'],r['value']) and r['name'] not in regular
            regular[r['name']]=sig
    assert set(regular)==set(g.NAMES) and len(others)==4
    bins=set(k for sig in regular.values() for k in sig)
    shared={k:[a for a,v in enumerate(sig,1) if v in bins] for k,sig in others.items()}
    assert len(bins)==12 and {k:s for k,s in shared.items() if s}=={'3-48-776-6613-12296-19584-26214-273':[1,7,8,14]}
    print('Six regular classes, twelve interior bins. The only nonregular overlap is the seven-hat class at normals 1,7,8,14.',flush=True)


def formula(normal):
    totals=Counter()
    for i,j,C,possible in g.chart_placements(normal):
        fixed=len(set(g.old(C,normal)))
        left=len(set(C[:16]))-fixed
        for E in possible:
            right=len(set(E[:16]))-fixed
            totals[g.NAMES[i],g.NAMES[j]]+=sum(comb(left,k)*comb(right,k)*factorial(k) for k in range(min(left,right)+1))
    return totals


def check_axis(a,rows):
    totals=Counter();result=Counter();nodes=0;leaves=0
    for n,r in enumerate(rows):
        assert n==r['orbit']
        totals[r['left'],r['right']]+=r['multiplicity']
        result[r['result']]+=1
        c1,c2=(Fraction(g.VALUES[g.NAMES.index(r[k])]) for k in ('left','right'))
        if r['result']=='incompatible':
            assert Fraction(r['cost'])>=Fraction(7,4)*(c1+c2-Fraction(32,5))
        else:
            assert r['result']=='pass' and Fraction(r['ceiling'])<=Fraction(16,5)
            nodes+=r['nodes'];leaves+=r['leaves']
    assert totals==formula(a)
    return dict(placements=sum(totals.values()),orbits=len(rows),incompatible=result['incompatible'],passes=result['pass'],nodes=nodes,leaves=leaves)


def main():
    p=argparse.ArgumentParser()
    p.add_argument('--layout-only',action='store_true')
    args=p.parse_args()
    results=json.loads((ROOT/'receipt.json').read_text())
    check_models()
    for a in range(1,4):
        if args.layout_only:
            actual=Counter();n=0
            for i,j,C,E,m in g.representatives(a,False):
                actual[g.NAMES[i],g.NAMES[j]]+=m;n+=1
            assert actual==formula(a) and sum(actual.values())==results[str(a)]['placements'] and n==results[str(a)]['orbits']
            continue
        data=subprocess.check_output([sys.executable,'-B',str(ROOT/'all_books.py'),'--all','--normal',str(a)])
        result=check_axis(a,[json.loads(s) for s in data.splitlines()])
        result['sha256']=sha256(data).hexdigest()
        assert result==results[str(a)],(result,results[str(a)])
        print(a,result,flush=True)


if __name__=='__main__':main()
