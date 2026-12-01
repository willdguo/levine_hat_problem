"""Locate a five-position separating inequality for the exact four-marginal optimizer."""
from fractions import Fraction as F
import json
from pathlib import Path
import check_certificate as ver

HERE=Path(__file__).resolve().parent


def run():
    p=json.loads((HERE/'lp4-exact.json').read_bytes())
    y=json.loads((HERE/'five_prices.json').read_bytes());den=y['price_denominator']
    subs=ver.local_subsets(5);tables=[];actual=[]
    for (S,_,ids),prices in zip(subs,y['local_dual_prices']):
        table=[prices[i] for i in ids];tables.append(table)
        val=F(0)
        for code,prob in p['orbit_masses']:
            word=ver.decode(code,8)
            orbit={ver.act(word,z,s) for z,s in ver.GROUP}
            val+=F(prob)*sum(table[ver.encode(tuple(w[t] for t in S))] for w in orbit)/(len(orbit)*den)
        actual.append(val)
    best=[None]*len(subs)
    for seq in ver.partitions(5,False):
        codes=ver.physical_codes(seq,5);scale=1024//len(codes)
        for j,table in enumerate(tables):
            v=sum(map(table.__getitem__,codes))*scale
            if best[j] is None or v>best[j]:best[j]=v
    rows=[]
    for (S,_,_),val,top in zip(subs,actual,best):
        cap=F(top,1024*den)
        rows.append(dict(subset=list(S),physical_max=str(cap),four_optimizer=str(val),excess=str(val-cap)))
    assert sum(F(row['excess'])>0 for row in rows)>0
    (HERE/'five_separations.json').write_text(json.dumps(rows,indent=2)+'\n')
    for row in rows:print(row['subset'],row['excess'],float(F(row['excess'])))


if __name__=='__main__':run()
