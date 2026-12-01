"""Durable third-target interval status with explicit source classes."""
import json,sys
from fractions import Fraction as F
from pathlib import Path
import model as m, fano_geometry

def snap():
    rows=[];count={}
    for label,dirname in [('initial','scan'),('prior_repair','accepted'),('window','window/receipts')]:
        size=0
        for f in (m.HERE/dirname).glob('*.json'):
            h=json.loads(f.read_bytes());
            if h.get('accepted') and F(h['upper'])<=m.T:
                rows.append((h['l'],h['r'],F(h['p']),F(h['q'])));size+=1
        count[label]=size
    for h in fano_geometry.regions():
        if F(h['score'])<=m.T: rows.append((h['l'],h['r'],F(h['p']),F(h['q'])))
    rows.append((8659,8662,F(33,64),F(133,256)))
    sealed=m.CONT/'far/third_upper_delegated/complete.json'
    if sealed.exists():
        raw=sealed.read_bytes();assert m.admin.sha(raw)=='32f09fe321202fdf7bdc6fcd7563ee8db871010a4a76f4b5c2fb515aa6b714f4';h=json.loads(raw);assert h['complete_geometry'] and F(h['max_upper'])<=m.T;rows.append((8775,8900,F(1,2),F(1)));count['sparse_full']=len(h['selected'])
    rows.append((8650,8900,F(1,2),F(1,2)+4*(m.T-F(313,500))))
    knots=sorted({v for l,r,p,q in rows for v in (l,r)}|{8650,8900})
    for a,b in zip(knots,knots[1:]):rows.append((a,b,F(17,4)-F(a,10000)-4*m.T,F(1)))
    left=m.missing(8650,8900,F(1,2),F(1),rows)
    def area(rects):return sum((r-l)*(q-p) for l,r,p,q in rects)
    gs=[]
    for name in ('delegated-root.json','delegated-handoff-block.json','delegated-sparse-extension.json'):
        h=json.loads((m.HERE/name).read_bytes());a,b,p,q=h['domain'];gs.append((a,b,F(p),F(q)))
    mine=[]
    for l,r,p,q in left:
        if l<8775:mine+=m.missing(l,min(r,8775),p,q,gs)
    res=dict(target=str(m.T),generated_from=count,gaps=[[a,b,str(p),str(q)] for a,b,p,q in left],overall_uncovered_fraction=str(area(left)/125),
             my_uncovered_area=str(area(mine)),my_remaining_gaps=[[a,b,str(p),str(q)] for a,b,p,q in mine],complete=not left,
             note='Unfinished delegated subregions are credited only after receiving their full proof reports.')
    m.admin.atomic(m.HERE/'overall-status.json',m.admin.jsonbytes(res));print(len(left),float(area(left)/125),float(area(mine)),count,flush=True)
if __name__=='__main__':snap()
