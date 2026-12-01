"""Select a closed bridge cover using native receipts only; price it separately."""
from fractions import Fraction as F
from pathlib import Path
import json,hashlib
import model as m
HERE=m.HERE;T3=F(201,320);B=F(628391,10**6)

def load():
    cells=[]
    for name in ('scan','accepted','near','bridge','bridge/extra'):
        directory=HERE/name
        if not directory.is_dir():continue
        for fp in sorted(directory.glob('*.json')):
            h=json.loads(fp.read_bytes());v=h.get('upper');idx=h.get('index');
            if v in (None,'None') or idx is None or not isinstance(v,str):continue
            if h['l']>=8775 or h['r']>8775:continue
            t=B if name.startswith('bridge') else T3
            z=max(t,F(v));cells.append((h['l'],h['r'],F(h['p']),F(h['q']),z,idx,str(fp.relative_to(HERE)),h))
    return cells

def geometry():
    all_=load();qualified=[row for row in all_ if row[4]<=B]
    xs=sorted({8650,8775}|{x for l,r,*_ in all_ for x in (l,r)})
    low=F(1,2)+4*(B-F(313,500));qualified.append((8650,8775,F(1,2),low,B,-1,'analytic-thinning',{}))
    for a,b in zip(xs,xs[1:]):qualified.append((a,b,F(17,4)-F(a,10000)-4*B,F(1),B,-1,'analytic-paid',{}))
    gaps=m.missing(8650,8775,F(1,2),F(1),[c[:4] for c in qualified]);selected=set();critical=set()
    for l,r in zip(xs,xs[1:]):
        avail=[(i,*c[2:]) for i,c in enumerate(qualified) if c[0]<=l<r<=c[1]]
        cur=F(1,2)
        while cur<1:
            options=[c for c in avail if c[1]<=cur<c[2]]
            if not options:cur=min([c[1] for c in avail if c[1]>cur]+[F(1)]);continue
            choice=max(options,key=lambda c:(c[2],c[5].startswith('analytic'),c[5].startswith('scan'),c[0] in selected,c[5]));selected.add(choice[0]);cur=choice[2]
    for a,b,lo,hi in gaps:
        kn=sorted({a,b}|{x for l,r,p,q,*_ in all_ if p<hi and lo<q for x in (l,r) if a<x<b})
        for ll,rr in zip(kn,kn[1:]):
            rel=[c for c in all_ if c[0]<=ll<rr<=c[1] and c[2]<hi and c[3]>lo]
            y=sorted({lo,hi}|{e for c in rel for e in c[2:4] if lo<e<hi})
            for p,q in zip(y,y[1:]):
                options=[c for c in rel if c[2]<=p<q<=c[3]]
                if options:critical.add(min(options,key=lambda z:(z[4],z[6]))[6])
    return all_,[qualified[i] for i in sorted(selected)],gaps,critical

def snapshot():
    records,selected,gaps,crit=geometry();area=sum((r-l)*(q-p) for l,r,p,q in gaps)/F(125,2)
    h=dict(target=str(B),selected=len(selected),remaining_area=str(area),gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps],critical=sorted(crit),complete=not gaps)
    m.admin.atomic(HERE/'bridge'/'geometry.json',m.admin.jsonbytes(h));print('bridge geometry',len(selected),'selected',len(gaps),'gaps',len(crit),'repair sources',float(area),flush=True);return h
if __name__=='__main__':snapshot()
