"""Apply frequency-relabelled maximizing-anchor prices to the fifteen nontriangle low-rank charts."""
import argparse,gzip,json,os
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import classify,joint_anchor_price as engine
import price_boundary
from quotients import put
BASE=classify.native.HERE;OUT=BASE.parent/'low_anchor'
def records():
    for label in ('through-four','rank-five'):
        j=json.loads((BASE/'classes'/label/'verified.json').read_bytes())
        for h in j['values']:
            if F(h['value'])<=F(16,5):continue
            edges,heads=classify.verify_boundary.physical(h['row']);counts=sorted(Counter(tuple(sorted(e)) for e in edges).values(),reverse=True)
            if counts[:3]==[4,4,4]:continue
            yield h,label,heads

def run(o):
    global engine
    if o.mixed:import mixed_anchor_price as engine
    OUT.mkdir(exist_ok=True);db=OUT/'seeds';db.mkdir(exist_ok=True);engine.OUT=OUT
    work=sorted(records(),key=lambda z:(F(z[0]['value'])>F(325,100),z[2]>5,-float(F(z[0]['value']))))
    if o.subset=='extras':work=[z for z in work if z[0]['source']!='pinned']
    if o.subset=='original':work=[z for z in work if z[0]['source']=='pinned']
    for h,label,heads in work:
        key=h['key'];seed=db/(key+'.json.gz')
        if not seed.exists():
            cert=price_boundary.price(h['row']);assert cert['value']==h['value'];put(seed,gzip.compress(engine.js(cert),mtime=0))
        cert=json.loads(gzip.decompress(seed.read_bytes()));assert classify.verify_boundary.check(cert)==(F(h['value']),F(h['value']))
        engine.solve(cert,key,o.rounds)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--rounds',type=int,default=10);p.add_argument('--mixed',action='store_true');p.add_argument('--subset',choices=['original','extras','all'],default='all');a=p.parse_args();run(a)
