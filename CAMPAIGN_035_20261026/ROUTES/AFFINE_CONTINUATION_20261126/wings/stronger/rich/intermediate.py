"""Compute the exact minimax geometric ceiling offered by stored recoverable proofs."""
from fractions import Fraction as F
import json,hashlib
from pathlib import Path
HERE=Path(__file__).resolve().parent;V1=HERE.parent/'band-r31_signed_upper_wing-8650-8900'
T=F(1571,2500);PRIOR=F(62849999,100000000)

def parse(k):
    l,r,a,b,c,*d=map(int,k.split('/'));return l,r,F(a,b),F(c,d[0] if d else 1)

def run():
    cells=[(8650,8900,F(1,2),F(1),PRIOR,'previous-unrestricted')]
    def read(directory,field,near,archive=False):
        for f in directory.glob('*.json'):
            h=json.loads(f.read_bytes())
            if field not in h or 'key' not in h or h[field] in (None,'None'):continue
            if near and not archive:
                if not h.get('dual'):continue
                dg=hashlib.sha256((directory/h['dual']).read_bytes()).hexdigest();assert dg==h['dual_sha']
            z=max(T,F(h[field]));l,r,p,q=parse(h['key']);l=h.get('l',l);r=h.get('r',r);p=F(h.get('p',p));q=F(h.get('q',q));cells.append((l,r,p,q,z,str(f.relative_to(HERE.parents[2]))))
    read(V1,'upper',False);read(V1/'attempts','original_upper',True,True);read(HERE/'receipts','upper',False);read(HERE/'attempts','bound',True)
    ci=HERE.parents[2]/'central/upper_delegated';read(ci/'misses','upper',True);read(ci/'leaves','upper',False)
    sf=HERE.parents[2]/'far/upper_delegated';read(sf/'receipts','upper',False)
    endpoints=sorted({v for l,r,p,q,z,h in cells for v in (l,r)});worst=T;witness=[]
    for a,b in zip(endpoints,endpoints[1:]):
        active=[c for c in cells if c[0]<=a and c[1]>=b];ys=sorted({e for c in active for e in c[2:4]})
        for lo,hi in zip(ys,ys[1:]):
            z,h=min((u,k) for _,_,p,q,u,k in active if p<=lo and hi<=q)
            if z>worst:worst=z;witness=[]
            if z==worst:witness.append([a,b,str(lo),str(hi),h])
    result=dict(premise=str(T),baseline=str(PRIOR),diagnostic_ceiling=str(worst),cells=len(cells),tight_boxes=witness,fresh_aggregate_replay=False)
    out=HERE/'intermediate.json';tmp=out.with_suffix('.working');tmp.write_text(json.dumps(result,indent=2)+'\n');tmp.replace(out)
    print('Geometric intermediate signed ceiling',worst,'tight boxes',len(witness),'source-backed records',len(cells),flush=True)

if __name__=='__main__':run()
