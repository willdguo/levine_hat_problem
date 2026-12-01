"""Compress the certified union and its complement into exact closed interval lists."""
from fractions import Fraction as F
import json
import scan as s
from pathlib import Path
def snapshot():
    native=[json.loads(f.read_bytes()) for f in (s.HERE/'receipts').glob('*.json')];nested=s.external()
    boxes=[s.rect(h) for h in native+nested if h['passes']]
    extra=[]
    for f in (s.HERE/'repairs').glob('*.json'):
        h=json.loads(f.read_bytes())['candidate'];assert F(h['upper'])<=s.T;extra.append(s.rect(h))
    boxes+=extra
    boxes.append((8650,8775,F(1,2),F(1,2)+4*(s.T-F(313,500))))
    for l in range(8650,8775):boxes.append((l,l+1,F(17,4)-F(l,10000)-4*s.T,F(1)))
    slabs=[]
    for l in range(8650,8775):
        active=sorted((p,q) for a,b,p,q in boxes if a<=l<l+1<=b);reg=[]
        for p,q in active:
            if not reg or reg[-1][1]<p:reg.append([p,q])
            else:reg[-1][1]=max(reg[-1][1],q)
        if slabs and slabs[-1][2]==reg:slabs[-1][1]=l+1
        else:slabs.append([l,l+1,reg])
    holes=s.prior.missing(*s.RANGE,boxes);area=sum((r-l)*(q-p) for l,r,p,q in holes)/F(125,2)
    result=dict(pin=s.PIN,target=str(s.T),source_priced=len(native)+len(nested),source_passes=sum(h['passes'] for h in native+nested),repairs=len(extra),baseline_complete=len(native)==309 and len(nested)==66,selected_closed_density_slabs=[[l,r,[[str(p),str(q)] for p,q in z]] for l,r,z in slabs],uncovered_open_interiors=[[l,r,str(p),str(q)] for l,r,p,q in holes],uncovered_fraction=str(area),complete=not holes)
    s.atomic(s.HERE/'geometry.json',s.js(result));print(result['source_priced'],result['source_passes'],str(area),len(slabs),len(holes))
if __name__=='__main__':snapshot()
