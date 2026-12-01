"""Assemble a conditional upper bound from already-replayed successful and near-miss duals."""
from bisect import bisect_left
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path
import run_slab as evidence

HERE=Path(__file__).resolve().parent
BASE=HERE/'band-r31_signed_middle_upper-8500-8650'
KERNEL=HERE/'kernel-receipts-8500-8650'
RAW=HERE/'raw_grid/witnesses'

def main():
    t=evidence.TARGET
    boxes=[]
    for directory,tag in ((BASE,'base'),(KERNEL,'kernel'),(RAW,'raw')):
        iid=evidence.sha((directory/'inputs.json').read_bytes())
        for path in sorted([*directory.glob('*.json'),*(directory/'attempts').glob('*.json')]):
            row=json.loads(path.read_bytes())
            if row.get('inputs')!=iid or 'key' not in row:continue
            key=row['key']
            l,r,pa,pb,qa,*qb=map(int,key.split('/'))
            p0,q0=F(pa,pb),F(qa,qb[0] if qb else 1)
            method=row.get('method',tag)
            if 'box' in row:
                x,y,p,q=row['box'];p,q=F(p),F(q)
                assert l<=x<y<=r and p0<=p<q<=q0
            else:
                x,y=l,r;p,q=F(row['p']),F(row['q'])
                assert p0<=p<q<=q0
            if 'upper' in row:upper=F(row['upper'])
            elif row.get('original_upper') is not None:
                upper=F(row['original_upper']);method='archive'
            else:continue
            if method=='paid':
                assert max(F(5,8),F(17,16)-(F(l,10000)+p)/4)==upper
            elif 'dual' in row:
                c=path.parent/row['dual']
                assert evidence.sha(c.read_bytes())==row['dual_sha']
            else:assert method=='archive'
            boxes.append((max(t,upper),x,y,p,q,str(path.relative_to(HERE)),evidence.sha(path.read_bytes()),method))
    xs=sorted({8500,8650,*[x for _,l,r,*_ in boxes for x in (l,r) if 8500<x<8650]})
    ys=sorted({F(1,2),F(1),*[z for _,l,r,p,q,*_ in boxes for z in (p,q)]})
    grid=[[-1]*(len(ys)-1) for x in xs[:-1]]
    for i,(bound,l,r,p,q,*_) in sorted(enumerate(boxes),key=lambda v:(v[1][0],v[1][5])):
        for ix in range(bisect_left(xs,max(l,8500)),bisect_left(xs,min(r,8650))):
            for iy in range(bisect_left(ys,p),bisect_left(ys,q)):
                if grid[ix][iy]<0:grid[ix][iy]=i
    contributors=set(i for row in grid for i in row)
    assert -1 not in contributors
    worst=max(boxes[i][0] for i in contributors)
    receipts=[dict(box=[l,r,str(p),str(q)],ceiling=str(v),receipt=rel,sha=sha,method=method)
              for i,(v,l,r,p,q,rel,sha,method) in enumerate(boxes) if i in contributors]
    critical=[tuple((xs[ix],xs[ix+1],str(ys[iy]),str(ys[iy+1]),boxes[i][5]))
              for ix,row in enumerate(grid) for iy,i in enumerate(row) if boxes[i][0]==worst]
    output=dict(conditional_score_premise=str(t),coefficient_band=[8500,8650],density=['1/2','1'],
                signed_ceiling=str(worst),probability_ceiling=str((5+worst)/16),
                critical_elementary_cells=critical,witness_count=len(receipts),witnesses=receipts)
    target=HERE/'provisional-envelope.json'
    evidence.atomic(target,evidence.jsonbytes(output))
    print('Geometric envelope',worst,float(worst),'P',float((5+worst)/16),'selecting',
          len(receipts),'receipts. Critical cells',critical[:6])
if __name__=='__main__':main()
