"""Intermediate envelope of unconditional upper bounds, separating witnesses and diagnostics."""
from collections import Counter
from fractions import Fraction as F
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
WINGS=HERE.parents[1]/'wings'/'third'
T=F(201,320)
OLD=F(1571,2500)
def collect():
    boxes=[(8775,8900,F(1,2),F(1),OLD,'prior',True)]
    def add(l,r,p,q,u,tag,cert):
        l=max(8775,l);r=min(8900,r)
        if l<r and p<q and u is not None and u!='None':
            boxes.append((l,r,F(p),F(q),max(T,F(u)),tag,cert))
    for sub in ('scan','accepted','near'):
        for fn in (WINGS/sub).glob('*.json'):
            h=json.loads(fn.read_bytes())
            add(h['l'],h['r'],F(h['p']),F(h['q']),h.get('upper'),sub+'/'+fn.name,True)
    for sub in ('receipts','near'):
        for fn in (HERE/sub).glob('*.json'):
            h=json.loads(fn.read_bytes())
            add(h['l'],h['r'],F(h['p']),F(h['q']),h.get('upper'),'local-'+sub+'/'+fn.name,True)
    for line in (HERE/'attempts.jsonl').read_bytes().splitlines():
        h=json.loads(line);i,l,r,p,q,*_=h['signature']
        add(l,r,F(p),F(q),h['upper'],'unpersisted-attempt '+str(i),False)
    return boxes

def analyze(boxes):
    edges=sorted({v for l,r,*_ in boxes for v in (l,r)});worst=T;hard=[];sumgap=F(0);area=F(0)
    for l,r in zip(edges,edges[1:]):
        primary=[(p,q,v,src) for a,b,p,q,v,src,_ in boxes if a<=l<r<=b]
        dens=sorted({v for p,q,u,src in primary for v in (p,q)})
        cap=F(17,16)-F(l,40000); crossing=2*(cap-F(501,1000))
        for p,q in zip(dens,dens[1:]):
            u,src=min((v,tag) for lo,hi,v,tag in primary if lo<=p<q<=hi)
            point=max(p,min(q,crossing))
            upper=max(T,min(u,F(501,1000)+point/4,cap-point/4))
            if upper>worst:worst=upper;hard=[]
            if upper==worst and upper>T:hard.append((l,r,str(p),str(q),src))
            if upper>T:
                area+=(r-l)*(q-p);sumgap+=(r-l)*(q-p)*(upper-T)
    return {'upper':str(worst),'decimal':float(worst),'probability':str((5+worst)/16),'hard':hard,'uncovered_fraction':str(area/F(125,2)),'area_weighted_mean_gap':str(sumgap/F(125,2))}
if __name__=='__main__':
    b=collect();a=analyze([v for v in b if v[-1]]);d=analyze(b)
    out={'target':str(T),'source_backed':a,'including_unpersisted_diagnostic_bounds':d,'snapshot_rows':len(b)}
    (HERE/'frontier.json').write_text(json.dumps(out,indent=2)+'\n')
    for name,entry in (('source',a),('diagnostic',d)):
        print(name,entry['upper'],entry['decimal'],entry['probability'],len(entry['hard']),entry['hard'][:2])
