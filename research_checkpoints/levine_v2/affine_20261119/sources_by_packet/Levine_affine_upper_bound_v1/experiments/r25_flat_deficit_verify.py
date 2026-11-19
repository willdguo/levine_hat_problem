"""Exact marked-deficit moment proof for sparse non-hyperplane high sets."""
import argparse
from fractions import Fraction as F
from math import comb
from pathlib import Path
import json

import r25_flat_sparse_refined as sparse


TARGET=F(81,125)
SAVE=Path(__file__).with_name('r25_flat_deficit_certificates.json')


def lp(m,m_hi,scores,scores_hi,lo,hi,clebsch):
    # Variables in column order: probabilities P_0,...,P_4,
    # expected high deficits H_1,...,H_4 and low deficits L_0,...,L_4.
    rows=[]
    rhs=[]
    def add(p=(),h=(),l=(),b=0):
        rows.append(list(p or [0]*5)+list(h or [0]*4)+list(l or [0]*5))
        rhs.append(b)
    p=range(5)
    h=range(1,5)
    d=1-m/2
    for degree,coefficient in enumerate((1,7,21,28)):
        moment=[comb(k,degree) for k in p]
        add(p=moment,b=coefficient*hi**degree)
        add(p=[-x for x in moment],b=-coefficient*lo**degree)
    # t=P_4. The energy lower bound uses sum-freeness; its right side
    # is monotone in w. For w>1/4 an odd five-circuit bounds energy above.
    add(p=[0,0,0,0,-1],b=-7*lo**4/(1-lo))
    add(p=[0,0,0,0,1],b=7*hi**3)
    if clebsch>=1:
        add(p=[0,0,0,0,1],b=F(455,4096))
    if clebsch>=2:
        add(p=[0,0,0,0,-1],b=-F(7*208,125)*lo**4)
    for k in p:
        need=max(F(0),min(k*m+(7-k)*d-7*scores[k],
                          k*m_hi+(7-k)*(1-m_hi/2)-7*scores_hi[k]))
        add(p=[need*(i==k) for i in p],h=[-int(i==k) for i in h],l=[-int(i==k) for i in p])
    # Conditional on one distinguished point its six neighbors have
    # marginal high density w. Of their 15 unordered pairs, 12 come
    # from triples independent of the chosen point. On the other three,
    # two simultaneous highs forbid the chosen point from being high.
    add(h=[k-1-6*hi for k in h])
    add(h=[6*lo-k+1 for k in h])
    add(l=[k-6*hi for k in p])
    add(l=[6*lo-k for k in p])
    add(h=[comb(k-1,2)-12*hi**2 for k in h])
    add(h=[12*lo**2-comb(k-1,2) for k in h])
    add(l=[12*lo**2-comb(k,2) for k in p])
    add(l=[comb(k,2)-12*hi**2-3*hi for k in p])
    return rows,rhs


def discover(rows,rhs):
    from scipy.optimize import linprog
    result=linprog([0]*5+[1]*9,A_ub=[[float(x) for x in row] for row in rows],
                   b_ub=[float(x) for x in rhs],bounds=(0,None),method='highs')
    assert result.success
    return {i:str(F(max(0.,-float(x))).limit_denominator(10**6))
            for i,x in enumerate(result.ineqlin.marginals) if x < -1e-10}


def proves(m,hi,rows,rhs,dual,target=TARGET):
    # Positive multipliers for A x <= b. x>=0, P_k<=1,
    # H_k,L_k<=70 from Q-8n >= -9 and M,d<=1.
    residual=[F(0)]*5+[F(1)]*9
    lb=F(0)
    for i,s in dual.items():
        i=int(i);z=F(s)
        assert z>=0
        lb-=z*rhs[i]
        for j,x in enumerate(rows[i]):
            residual[j]+=z*x
    lb+=sum(min(F(0),r)*cap for r,cap in zip(residual,[1]*5+[70]*9))
    d=1-m/2
    return d+hi*(m-d)-lb/7 <= target


def regimes():
    singleton=((sparse.LOW,F(71,100),(F(159,250),F(0))),
               (F(71,100),F(311,400),(F(127,200),F(0))),
               (F(311,400),sparse.HIGH,(F(6,7),F(-2,7))))
    out=set()
    for l3,r3,q3 in sparse.B3:
        for l4,r4,q4 in sparse.B4:
            for l1,r1,q1 in singleton:
                left,right=max(sparse.LOW,l1,l3,l4),min(F(227,250),r1,r3,r4)
                if left>right:
                    continue
                if left==right:
                    continue
                # The local score and comparison function are affine throughout
                # the placed M interval. A common dual must cover that entire
                # interval, since independently chosen endpoint duals may cross.
                from math import ceil
                num=max(1,ceil((right-left)*1000))
                grid=[left+(right-left)*i/num for i in range(num+1)]
                def scores(m):
                    return (1-m/2,sparse.base.at(q1,m),sparse.base.at(sparse.base.B2,m),
                            sparse.base.at(q3,m),sparse.base.at(q4,m))
                for a,b in zip(grid,grid[1:]):
                    out.add((a,b,scores(a),scores(b)))
    return sorted(out)


def run(generate):
    stored={} if generate else json.loads(SAVE.read_text())
    count=0
    for m,m_hi,scores,scores_hi in regimes():
        d=1-m/2
        def check(lo,hi,clebsch,depth):
            nonlocal count
            if d+hi*(m-d)<=TARGET:
                return
            rows,rhs=lp(m,m_hi,scores,scores_hi,lo,hi,clebsch)
            key='/'.join(map(str,(m,m_hi,lo,hi,clebsch)))
            if generate:
                z=discover(rows,rhs)
                if proves(m,hi,rows,rhs,z):
                    stored[key]=z
                    count+=1
                    return
            elif key in stored:
                assert proves(m,hi,rows,rhs,stored[key]),key
                count+=1
                return
            assert depth<16,(m,lo,hi)
            middle=(lo+hi)/2
            check(lo,middle,clebsch,depth+1)
            check(middle,hi,clebsch,depth+1)
        for lo,hi,clebsch in ((F(0),F(1,4),0),(F(1,4),F(19,64),1),(F(19,64),F(5,16),2)):
            check(lo,hi,clebsch,0)
    assert count==len(stored)
    if generate:
        SAVE.write_text(json.dumps(stored,indent=1,sort_keys=True)+'\n')
    print('Exact marked-deficit bound S<=81/125 for 0.708<=M<=0.908;',
          count,'interval duals;',len(regimes()),'M intervals.')


if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--generate',action='store_true')
    run(parser.parse_args().generate)
