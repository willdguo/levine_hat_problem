"""Average weighted high and low deficits with rigorous two-parameter duals."""
import argparse
from fractions import Fraction as F
from math import ceil
from pathlib import Path
import json

import r25_flat_deficit_verify as deficit
import r25_flat_tilt_verify as tilt
import r25_flat_sparse_refined as sparse


TARGET=F(129,200)
SAVE=Path(__file__).with_name('r25_flat_tilt_moments.json')


def parameters(m,mid):
    d=1-m/2
    q0= F(159,250) if mid<=F(91,125) else d
    q1=F(159,250) if mid<F(71,100) else F(127,200) if mid<F(311,400) else (6-2*m)/7
    q2=F(9,14)
    q3=(F(15,28)+m/6 if mid<=F(3,4) else (10-m)/14 if mid<=F(4,5) else
        F(23,35) if mid<=F(21,25) else (5+5*m)/14)
    q4=(F(39,56)-m/14 if mid<=F(23,32) else F(2,7)+m/2)
    if mid>sparse.HIGH:
        q2,q3,q4=(d+F(k,7)*(m-d) for k in (2,3,4))
    weighted=[]
    for k in range(1,5):
        val=next((a+b*m for lo,hi,a,b in tilt.PIECES[k] if lo<=mid<=hi),F(0))
        weighted.append(val)
    return (q0,q1,q2,q3,q4),weighted


def regimes():
    knots={tilt.LOW,tilt.HIGH,F(71,100),F(311,400),F(3,4),F(4,5),F(21,25),
           F(23,32),sparse.HIGH}
    for vv in tilt.PIECES.values():
        for x,y,a,b in vv:
            knots.update([x,y])
    out=[]
    for lo,hi in zip(sorted(knots),sorted(knots)[1:]):
        if not tilt.LOW<=lo<=hi<=tilt.HIGH:
            continue
        n=ceil(500*(hi-lo))
        grid=[lo+(hi-lo)*i/n for i in range(n+1)]
        out.extend(zip(grid,grid[1:]))
    return out


def run(generate):
    data={} if generate else json.loads(SAVE.read_text())
    count=0
    for m,mm in regimes():
        d=1-m/2
        q,w1=parameters(m,(m+mm)/2);qq,w2=parameters(mm,(m+mm)/2)
        def check(lo,hi,clebsch,depth):
            nonlocal count
            if d+hi*(m-d)<=TARGET:
                return
            rows,rhs=deficit.lp(m,mm,q,qq,lo,hi,clebsch)
            for k,weight in enumerate(map(min,w1,w2),1):
                row=[0]*14
                row[k]=weight;row[4+k]=F(-1,2);row[9+k]=-1
                rows.append(row);rhs.append(0)
            if clebsch==2:
                # Total high deficit of a full five-circuit, compared with its
                # compulsory Walsh errors and the mass of E on its five fibres.
                rows.append([0]*5+[-1]*4+[0]*5)
                rhs.append(-7*(16*lo-4)*max(7*m-5,0)/32)
            key='/'.join(map(str,(m,mm,lo,hi,clebsch)))
            if generate:
                z=deficit.discover(rows,rhs)
                if deficit.proves(m,hi,rows,rhs,z,TARGET):
                    data[key]=z;count+=1
                    return
            elif key in data:
                assert deficit.proves(m,hi,rows,rhs,data[key],TARGET),key
                count+=1
                return
            assert depth<17,(m,mm,lo,hi)
            half=(lo+hi)/2
            check(lo,half,clebsch,depth+1)
            check(half,hi,clebsch,depth+1)
        for lo,hi,clebsch in ((F(0),F(1,4),0),(F(1,4),F(19,64),1),(F(19,64),F(5,16),2)):
            check(lo,hi,clebsch,0)
    assert count==len(data)
    if generate:
        SAVE.write_text(json.dumps(data,separators=(',',':'),sort_keys=True)+'\n')
    print('Certified sparse S<=',TARGET,'on',len(regimes()),'M intervals,',count,'two-parameter exact duals.')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--generate',action='store_true')
    run(parser.parse_args().generate)
