"""Create a rational density/coefficient subdivision plan from the actual geometric holes."""
import argparse
from fractions import Fraction as F
from math import ceil,floor
import json
from pathlib import Path

import intervals
import check as state

HERE=state.HERE


def read():
    output=[]
    dirs=[HERE/'receipts',HERE/'intervals'/'receipts',*sorted(HERE.glob('oriented-*/receipts'))]
    for d in dirs:
        if not d.exists():continue
        for f in d.glob('*.json'):
            x=json.loads(f.read_bytes())
            if x['passed']:
                l,r,p,q=x['box'];output.append((l,r,F(p),F(q)))
    return output


def generate(l,r,p,q,known,max_m,pden,depth,nominal):
    plans=[];entries=set()
    def append(box,level):
        a,b,x,y=box
        missing=intervals.exact_gaps(box,known)
        if not missing:return
        for u,v in missing:
            need=(a,b,x,y) if nominal else (a,b,u,v)
            if need not in entries:
                plans.append(need);entries.add(need)
            if level>=depth:continue
            a0,b0,p0,q0=need
            if level%2==0 and b0-a0>=2:
                mid=(a0+b0)//2
                append((a0,mid,p0,q0),level+1);append((mid,b0,p0,q0),level+1)
            else:
                mid=(p0+q0)/2
                append((a0,b0,p0,mid),level+1);append((a0,b0,mid,q0),level+1)
            if nominal:break
    # Lay down checker-compatible integer coefficient endpoints; subdivide equal
    # widths. Include density-grid points and exact boundaries of genuine gaps.
    nm=ceil((r-l)/max_m)
    cuts=[l+(r-l)*i//nm for i in range(nm+1)]
    for a,b in zip(cuts,cuts[1:]):
        gaps=intervals.exact_gaps((a,b,p,q),known)
        for x,y in gaps:
            points=[x,*[F(j,pden) for j in range(floor(x*pden)+1,ceil(y*pden))],y]
            for u,v in zip(points,points[1:]):append((a,b,u,v),0)
    return plans


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('output',type=Path)
    ap.add_argument('--m',nargs=2,type=int,default=[8500,8650]);ap.add_argument('--p',nargs=2,type=F,default=[F(1,2),F(1)])
    ap.add_argument('--max-m-width',type=int,default=13);ap.add_argument('--p-grid',type=int,default=128)
    ap.add_argument('--depth',type=int,default=0);ap.add_argument('--nominal',action='store_true')
    a=ap.parse_args();assert 8500<=a.m[0]<a.m[1]<=8650 and F(1,2)<=a.p[0]<a.p[1]<=1
    assert a.max_m_width>=1 and a.p_grid>=1 and a.depth>=0
    plan=generate(*a.m,*a.p,read(),a.max_m_width,a.p_grid,a.depth,a.nominal)
    encoded=state.proof.jsonbytes([state.encode_box(t) for t in plan])
    state.proof.atomic(a.output,encoded)
    print(len(plan),'boxes',state.proof.sha(encoded))
