"""Fixed-coset certificate for four high pairs at large anchor coefficient."""
from fractions import Fraction as F
from pathlib import Path
import json
import argparse

import numpy as np

from r24_anchor_verify import check_dual, discover, flags, linear_group
from r24_flat_verify import ROOT, SIMPLEX, lift, physical, span

LEFT,RIGHT=F(817,1000),F(167,200)
TILT=F(5,16)
CAP=F(323,500)-F(1,10000)
SAVE=Path(__file__).with_name('r25_dense_four_weight.json')

def run(generate):
    catalogue=json.loads((ROOT/'r24_flat_certificates.json').read_text())
    group=linear_group()
    cert={} if generate else json.loads(SAVE.read_text())
    counts=[0,0]
    for key,kind in catalogue.items():
        if kind in ('signed','no-cover'):continue
        basis=tuple(map(int,key.split(',')))
        mask=np.bitwise_xor.outer([lift(s) for s in span(basis)],SIMPLEX)
        rows=1-2*((mask[:,:,None]>>np.arange(15))&1)
        leader=F(int(rows.sum(axis=2).max(axis=1).sum()),len(rows))
        if not physical(basis):continue
        for a,ps,high in flags(basis,group):
            if len(high)!=4:continue
            normals=[h for h in range(1,16)if (h&a).bit_count()%2==0 and
                     all((h&ps[i][0]).bit_count()%2 for i in high)]
            assert len(normals)==1
            h=normals[0]; counts[0]+=1
            if ((3-6*TILT)*leader+6+60*TILT-6*LEFT)/48<=CAP:continue
            units=np.eye(15,dtype=np.int64)
            anc=units[a-1]; con=list(units-anc)+[-anc,anc];rhs=[F(0)]*15+[-LEFT,RIGHT]
            for j,(b,c) in enumerate(ps):
                sign=-1 if j in high else 1
                con.append(sign*(anc+units[b-1]+units[c-1]));rhs.append(F(2*sign))
            obj=[F(3-6*TILT if (h&i).bit_count()%2 else 4)for i in range(1,16)]
            obj[a-1]=12*TILT
            ident='/'.join((key,str(a),str(h),','.join(map(str,high))))
            if generate:
                z=discover(rows,con,rhs,obj)
                cert[ident]={j:str(x)for j,x in enumerate(z) if x}
            else:
                z=[F(0)]*len(rhs)
                for j,x in cert[ident].items():z[int(j)]=F(x)
            assert check_dual(rows,con,rhs,obj,48*CAP-24*TILT,z),(ident, float(CAP))
            counts[1]+=1
    assert ((3-6*TILT)*F(48,5)+6+60*TILT-6*LEFT)/48<=CAP
    assert 14*F(9,16)+RIGHT<=F(48,5)
    assert len(cert)==counts[1]
    if generate:SAVE.write_text(json.dumps(cert,separators=(',',':'))+'\n')
    print('Four-high flags:',counts,'mean cap',CAP,'from',LEFT,'to',RIGHT)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--generate',action='store_true')
    run(p.parse_args().generate)
