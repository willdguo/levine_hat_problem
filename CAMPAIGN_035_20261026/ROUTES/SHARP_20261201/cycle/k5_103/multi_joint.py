"""Merged-fibre alignment among both old cycles and the new physical K5."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations,product
from pathlib import Path
import argparse,gzip,json
import numpy as np
from joint import jc,tape,check
import joint

HERE=Path(__file__).resolve().parent;NORMALS=[(1,9,10,12,14),(1,9,10,12,14),(1,2,6,12)]
frozen_old=tuple(jc.C)
def description(j,a):
    if j<2:
        order,labels,ties,norm,edges=frozen_old[j]
        from orbit import chart
        cells=chart(ties)[0]
    else:
        order=range(5);edges=tape.EDGE
        info=json.loads((HERE/f'a{a}.json').read_bytes());*_,labels,cells=tape.data(a,info['choice'])
        alt=HERE/f'cross-a{a}.json'
        if alt.exists():
            chosen=json.loads(alt.read_bytes());cells=dict(zip([x for x in tape.xs if min(x)!=max(x)],chosen['cells'],strict=True))
    return order,labels,cells,edges
def base_wit(j,a):
    *_,e=description(j,a);bs=next(jc.bases(a));ids=sorted({v for i in bs for v in e[i-1]});assert len(ids)==4
    r={k:i for i,k in enumerate(ids)};r[next(i for i in range(5)if i not in ids)]=4
    return dict(chart=j,anchor=a,bs=bs,ren=tuple(r[k] for k in range(5)),eps=0,shift=0)
def others(base,only_cross=False):
    *_,e=description(base['chart'],base['anchor']);goal=tuple(tuple(base['ren'][i] for i in e[v-1]) for v in base['bs']);ug=[sorted(x) for x in goal]
    for j,norms in enumerate(NORMALS):
        if only_cross and j==2:continue
        for a in norms:
            *_,ee=description(j,a)
            for bs in jc.bases(a):
                old=[ee[k-1] for k in bs];ids=sorted({z for edge in old for z in edge});assert len(ids)==4
                extra=next(k for k in range(5)if k not in ids)
                for p in permutations(range(4)):
                    ren=dict(zip(ids,p));ren[extra]=4;oe=tuple(tuple(ren[k]for k in z) for z in old)
                    if ug!=[sorted(x) for x in oe]:continue
                    want=tuple(x!=y for x,y in zip(oe,goal))
                    for eps,shift in product(range(2),range(8)):
                        if tuple(eps^jc.dot(v,shift) for v in range(1,8))==want:
                            yield dict(chart=j,anchor=a,bs=bs,ren=tuple(ren[k] for k in range(5)),eps=eps,shift=shift)
def model(d,xs,fresh):
    j=d['chart'];a=d['anchor'];order,l,cells,e=description(j,a)
    jc.C=[(order,l,None,None,e)]*3
    jc.chart=lambda _: (cells,None)
    allrows,b,u,targets,partition=joint.original(d,xs,fresh)
    selected=[int(u[r]) for r in l];shared=next(k for k in selected if selected.count(k)==2)
    ren=list(d['ren'])
    if fresh:ren[ren.index(4)]=5
    raw=(xs[:,ren]*(1-2*d['eps']))[:,order]
    sets=sorted(tuple(k for k,w in enumerate(raw) if cells.get(tuple(w))==i) for i,t in enumerate(selected) if t==shared)
    return allrows,b,u,np.array([shared]),sets
def run(verify=False):
    # Original/original identifications already have the stronger complete cell
    # checks. For a mixed collection take the new template as base whenever present.
    joint.model=model;rep=HERE/'joint-certs';rep.mkdir(exist_ok=True)
    for a in NORMALS[2]:
        base=base_wit(2,a);dest=rep/f'a{a}.json.gz';records=[]
        src=json.loads(gzip.decompress(dest.read_bytes())) if verify else None
        for d in others(base):
            for fresh in (False,True):
                rec=src[len(records)] if verify else {}
                if verify:assert rec['other']==json.loads(json.dumps(d)) and rec['fresh']==fresh
                k,w=check(base,d,fresh,weights=rec.get('weights') if verify else None,allow_search=not verify)
                if verify:assert k==rec['status'] and k in ('excluded','aligned')
                r=dict(other=d,fresh=fresh,status=k)
                if k=='excluded':r['weights']=w
                records.append(r)
        if verify:assert len(records)==len(src)
        else:dest.write_bytes(gzip.compress(json.dumps(records,separators=(',',':')).encode(),mtime=0))
        print('joint',a,len(records),Counter(h['status'] for h in records),Counter((h['other']['chart'],h['other']['anchor'],h['fresh']) for h in records if h['status']=='overlap'),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--verify',action='store_true');o=p.parse_args();run(o.verify)
