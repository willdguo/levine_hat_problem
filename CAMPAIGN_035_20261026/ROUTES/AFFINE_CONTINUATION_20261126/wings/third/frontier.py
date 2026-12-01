"""Exact geometry diagnostic for known conditional upper bounds and the two analytic wings."""
from fractions import Fraction as F
import json
from pathlib import Path
HERE=Path(__file__).resolve().parent
T=F(201,320);BASE=F(1571,2500)

def run():
    cs=[(8650,8900,F(1,2),F(1),BASE,'previous')]
    for dirname in ('scan','accepted','near'):
        work=HERE/dirname
        if not work.exists():continue
        for f in work.glob('*.json'):
            h=json.loads(f.read_bytes());number=h.get('upper');
            if number in (None,'None'):continue
            ub=max(T,F(number));cs.append((h['l'],h['r'],F(h['p']),F(h['q']),ub,f'{dirname}/{f.name}'))
    # Source proof at the smaller 12559/20000 threshold is stored in the shared
    # Fano pilot. Kept separate from direct native receipts in this diagnostic.
    pilot=HERE.parents[1]/'dual_search/fano/pilot-12559_20000-4-u2-oracle1-graph29/results.json'
    if pilot.exists():
        r=json.loads(pilot.read_bytes());assert r['key']=='8659/8662/33/64/133/256' and F(r['target'])==F(12559,20000)
        assert all(F(x['bound'])<=F(r['target']) for x in r['cases'] if x['label']!='native')
        assert len(r['cases'])==9
        cs.append((8659,8662,F(33,64),F(133,256),T,'prior-fano-pilot'))
    import fano_geometry
    cs.extend((h['l'],h['r'],F(h['p']),F(h['q']),F(h['score']),h['source']) for h in fano_geometry.regions())
    knots=sorted({v for l,r,p,q,ub,f in cs for v in (l,r)})
    missing=[];total=F(0);worst=T;necessary=[]
    for l,r in zip(knots,knots[1:]):
        rows=[(p,q,ub,f) for a,b,p,q,ub,f in cs if a<=l<r<=b]
        rows+=[(F(1,2),F(1,2)+4*(T-F(313,500)),T,'global-thinning'),(F(17,4)-F(l,10000)-4*T,F(1),T,'global-paid')]
        pts=sorted({p for u,v,ub,f in rows for p in (u,v)})
        for p,q in zip(pts,pts[1:]):
            v,src=min((ub,f) for u,y,ub,f in rows if u<=p<q<=y)
            if v>T:total+=(r-l)*(q-p);missing.append((l,r,p,q,v))
            if v>worst:worst=v;necessary=[]
            if v==worst:necessary.append([l,r,str(p),str(q),src])
    h=dict(target=str(T),baseline=str(BASE),intermediate_ceiling=str(worst),uncovered_area_fraction=str(total/125),missing_elementary_cells=len(missing),tight_witness=necessary,estimate_only=True)
    (HERE/'anytime.json').write_text(json.dumps(h,indent=2)+'\n');print(h['intermediate_ceiling'],str(float(total/125)),len(missing))
if __name__=='__main__':run()
