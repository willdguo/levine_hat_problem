"""Live geometry diagnostic, disregarding provenance classes; exact replay remains separate."""
import gzip,json,subprocess
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path
root=Path(__file__).resolve().parents[1]
target=F(1571,2500)
pin="51b697fce5d26401c8dc0ab347434a75cc94a484"
archive="research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments/r31_signed_upper_wing.json.gz"
keys=list(json.loads(gzip.decompress(subprocess.check_output(["git","show",f"{pin}:{archive}"],cwd=root))))
def parse(key):
    a,b,c,d,e,*f=map(int,key.split('/'))
    return a,b,F(c,d),F(e,f[0] if f else 1)
v1=root/'wings/stronger/band-r31_signed_upper_wing-8650-8900'
rich=root/'wings/stronger/rich/receipts'
cells=[]
for directory in [v1,rich]:
    for f in directory.glob('*.json'):
        h=json.loads(f.read_bytes())
        if 'upper' not in h or 'key' not in h or F(h['upper'])>target: continue
        l,r,_,_=parse(h['key'])
        cells.append((h.get('l',l),h.get('r',r),F(h['p']),F(h['q'])))
knots=sorted({8650,8900}|{v for l,r,p,q in cells for v in [l,r] if 8650<v<8900})
gaps=[]
for a,b in zip(knots,knots[1:]):
    intervals=sorted((p,q) for l,r,p,q in cells if l<=a and b<=r)
    y=F(1,2)
    for p,q in intervals:
        if p>y:gaps.append((a,b,y,p))
        y=max(y,q)
    if y<1:gaps.append((a,b,y,F(1)))
remaining=[]
for k in keys:
    l,r,p,q=parse(k)
    if any(max(l,a)<min(r,b) and max(p,u)<min(q,v) for a,b,u,v in gaps):
        remaining.append(k)
area=sum((b-a)*(v-u) for a,b,u,v in gaps)
print(len(cells),'receipts',len(remaining),'originals with true holes;',len(gaps),'gap strips;',
      f'{float(area/125):.4%} of the coefficient-density rectangle remains')
out=dict(complete=not gaps,unchecked_geometric_diagnostic=True, keys=remaining,
         gaps=[[a,b,str(u),str(v)] for a,b,u,v in gaps])
(root/'dual_search/upper_union_diagnostic.json').write_text(json.dumps(out,indent=2)+'\n')
