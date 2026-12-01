"""Exact coverage of closed coefficient and exterior-density rectangles."""
from fractions import Fraction as F
import json
from pathlib import Path
HERE=Path(__file__).resolve().parent
T=F(157,250)
DOMAIN=(8775,8900,F(1,2),F(1))
def rect(h):return h['l'],h['r'],F(h['p']),F(h['q'])
def missing(l,r,p,q,cells):
    xs=sorted({l,r}|{x for a,b,_,_ in cells for x in (a,b) if l<x<r});gaps={}
    for a,b in zip(xs,xs[1:]):
        ranges=sorted((max(u,p),min(v,q)) for x,y,u,v in cells if x<=a<b<=y and u<q and v>p);cur=p;rest=[]
        for u,v in ranges:
            if u>cur:rest.append((cur,u))
            cur=max(cur,v)
        if cur<q:rest.append((cur,q))
        for pair in rest:
            old=gaps.setdefault(pair,[])
            if old and old[-1][1]==a:old[-1]=(old[-1][0],b)
            else:old.append((a,b))
    return [(x,y,u,v) for (u,v),ranges in gaps.items() for x,y in ranges]
def analytic():
    out=[]
    # Shared low-density interval, and locally sharper high cutoffs.
    for l,r in zip(range(8775,8900,5),range(8780,8905,5)):
        pay=F(17,4)-F(l,10000)-4*T
        out.append(dict(l=l,r=r,p=str(pay),q='1',method='paid',upper=str(T),target=str(T),accepted=True))
    out.append(dict(l=8775,r=8900,p='1/2',q=str(F(1,2)+4*(T-F(313,500))),method='thin',upper=str(T),target=str(T),accepted=True))
    return out
def records():
    out=analytic()
    for folder in ('scan','receipts'):
        for f in sorted((HERE/folder).glob('*.json')):
            h=json.loads(f.read_bytes())
            if h['accepted'] and not (folder=='receipts' and h['method']=='weighted-window' and h['mode'] in (40,41)):
                out.append(h)
    return out
def status():
    files=sorted((HERE/'scan').glob('*.json'))
    rows=records();gaps=missing(*DOMAIN,[rect(h) for h in rows])
    result=dict(target=str(T),domain=[8775,8900,'1/2','1'],old_repriced=len(files),old_accepted=sum(json.loads(f.read_bytes())['accepted'] for f in files),
                added_analytic=len(analytic()),new_witnesses=sum('dual' in h for h in rows),provisional_native_high=sum(1 for f in (HERE/'receipts').glob('*.json') if (lambda h:h['method']=='weighted-window' and h['mode'] in (40,41))(json.loads(f.read_bytes()))),uncovered_area_fraction=str(sum((r-l)*(q-p) for l,r,p,q in gaps)/(F(125,2))),
                gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps])
    return result
if __name__=='__main__':
    import os
    out=status();dest=HERE/'progress.json';tmp=dest.with_suffix('.tmp');tmp.write_text(json.dumps(out,separators=(',',':'))+'\n');os.replace(tmp,dest)
    print({k:v for k,v in out.items() if k!='gaps'},'gap rectangles',len(out['gaps']))
