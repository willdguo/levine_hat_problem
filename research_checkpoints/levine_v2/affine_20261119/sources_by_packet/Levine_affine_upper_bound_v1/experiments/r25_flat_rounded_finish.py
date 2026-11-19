"""Close the narrow high-density exception to the rounded scalar comparison."""
from fractions import Fraction as F
from pathlib import Path
import json
import sys

import r25_dense_deficit_verify as dense
import r25_flat_trade_verify as trade
import r25_flat_rounded_scalar as scalar


TARGET=F(16,25)
SAVE=Path(__file__).with_name('r25_flat_rounded_finish.json')


def verify(generate):
    scalar.run(TARGET,sharp=True)
    local=dense.base.build()
    physical,_,_=trade.local_profiles()
    saved={} if generate else json.loads(SAVE.read_text())
    count=0
    worst=F(0)
    for a in range(736,762):
        m,n=F(a,1000),F(a+1,1000)
        bounds=dense.controls(local,a,a+1)
        marked=trade.interval_bounds(physical,20*a,20*(a+1))
        def check(p,r,level):
            nonlocal count,worst
            key='/'.join(map(str,(a,p,r)))
            # mu <= 1/2+M/4+1/1000. Only the zero-tilt direct accounting
            # row is needed in this interval.
            rows,rhs=dense.lp(m,n,p,r,bounds,outside_slack=F(1,1000),direct_tilts=(F(0),))
            row=[0]*21;row[5:10]=[-1]*5
            rows.append(row);rhs.append(-3*(1-n)/8)  # D_H >= delta/4
            for (k,i),bound in marked.items():
                row=[0]*21
                row[k]=bound;row[5+k]=-1;row[10+k]=-1;row[15+k]=-trade.TILTS[i]
                rows.append(row);rhs.append(0)
            if generate:
                z=dense.discover(rows,rhs)
            else:
                z=saved.get(key)
            if z is not None:
                bound=dense.certify(rows,rhs,z)
                if bound<=TARGET:
                    if generate:
                        saved[key]=z
                    worst=max(worst,bound);count+=1
                    return
                assert generate,(key,bound)
            assert level<16,(a,p,r)
            mid=(p+r)/2
            check(p,mid,level+1);check(mid,r,level+1)
        check(F(49,50),F(1),0)
    assert count==len(saved)
    if generate:
        SAVE.write_text(json.dumps(saved,separators=(',',':'),sort_keys=True)+'\n')
    print('Rounded S <=16/25; finished',count,'narrow-box exact duals, worst',worst)


if __name__=='__main__':
    verify('--generate' in sys.argv)
