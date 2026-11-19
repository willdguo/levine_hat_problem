"""Four-high affine-plane certificates outside the two graphs treated by signed enumeration."""
from fractions import Fraction as F
from pathlib import Path
import json
import argparse

import numpy as np

from r24_anchor_verify import check_dual, discover, flags, linear_group
from r24_flat_verify import ROOT, SIMPLEX, lift, physical, span

SIGNED_FLAGS = {'3,5,88/2/8/3,4,5,6','1,2,92/2/8/3,4,5,6'}
REGIMES = (
    (F(775,1000), F(796,1000), F(1,4), F(641,1000)),
    (F(794,1000), F(807,1000), F(9,32), F(641,1000)),
    (F(805,1000), F(827,1000), F(5,16), F(641,1000)),
    (F(825,1000), F(854,1000), F(11,32), F(641,1000)),
    (F(852,1000), F(865,1000), F(3,8), F(641,1000)),
)
SAVE=Path(__file__).with_name('r25_dense_four_ordinary.json')

def run_one(generate, left, right, tilt, cap, tag, cert):
    catalogue=json.loads((ROOT/'r24_flat_certificates.json').read_text())
    group=linear_group()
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
            ident='/'.join((key,str(a),str(h),','.join(map(str,high))))
            if ident in SIGNED_FLAGS:
                continue
            if ((3-6*tilt)*leader+6+60*tilt-6*left)/48<=cap:continue
            units=np.eye(15,dtype=np.int64)
            anc=units[a-1]; con=list(units-anc)+[-anc,anc];rhs=[F(0)]*15+[-left,right]
            for j,(b,c) in enumerate(ps):
                sign=-1 if j in high else 1
                con.append(sign*(anc+units[b-1]+units[c-1]));rhs.append(F(2*sign))
            obj=[F(3-6*tilt if (h&i).bit_count()%2 else 4)for i in range(1,16)]
            obj[a-1]=12*tilt
            ident=tag+'/'+ident
            if generate:
                z=discover(rows,con,rhs,obj)
                cert[ident]={j:str(x)for j,x in enumerate(z) if x}
            else:
                z=[F(0)]*len(rhs)
                for j,x in cert[ident].items():z[int(j)]=F(x)
            assert check_dual(rows,con,rhs,obj,48*cap-24*tilt,z),(ident, float(cap))
            counts[1]+=1
    assert ((3-6*tilt)*F(48,5)+6+60*tilt-6*left)/48<=cap
    assert 14*F(9,16)+right<=F(48,5)
    assert counts[0]==129
    return counts[1]

def run(generate):
    cert = {} if generate else json.loads(SAVE.read_text())
    total = 0
    for i,(left,right,tilt,cap) in enumerate(REGIMES):
        count = run_one(generate,left,right,tilt,cap,str(i),cert)
        total += count
        print('Four highs at tilt',tilt,'on',left,right,'give',cap,'using',count,'ordinary duals.')
    assert total == len(cert)
    if generate:
        SAVE.write_text(json.dumps(cert,separators=(',',':'))+'\n')

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--generate',action='store_true')
    run(parser.parse_args().generate)
