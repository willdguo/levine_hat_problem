"""Round the selected five-marginal discovery prices to small dyadic tables."""
from pathlib import Path
from fractions import Fraction as F
import json
import numpy as np
import local_lp as local


def run():
    k=5
    source=json.loads((local.HERE/'cg5-dual.json').read_bytes())
    old=source['price_denominator']; rr,sz,val,data=local.setup(k)
    for bits in range(2,21):
        den=2**bits;prices=[];pen=np.zeros(len(rr),dtype=np.int64);pay=0
        for a,d in zip(source['local_dual_prices'],data):
            table=np.array([round(F(v*den,old)) for v in a],dtype=np.int64)
            offset=max(set(map(int,table)),key=lambda q:(int((table==q).sum()),-abs(q)))
            table-=offset
            assert max(abs(int(v)) for v in table)*(2**(2*k))*len(data)<2**61
            pen+=d['P'].T@table
            pay+=int((d['C'].T@table).max())
            prices.append(table.tolist())
        upper=max(F(int(v))-F(int(z),den*int(s)) for v,z,s in zip(val,pen,sz))+F(pay,den*2**(2*k))
        print(bits,str(upper),float(upper),flush=True)
        if upper<=F(16,5):
            out=dict(k=k,ties=False,price_denominator=den,local_dual_prices=prices,upper=str(upper))
            (local.HERE/'five_prices.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
            break


if __name__=='__main__':run()
