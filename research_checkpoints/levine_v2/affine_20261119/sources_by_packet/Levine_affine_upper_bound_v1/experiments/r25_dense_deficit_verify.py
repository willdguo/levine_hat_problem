"""Exact dense-case comparison using marked-point deficit identities on an affine plane.

Default mode verifies stored rational duals. The optional --generate mode
uses SciPy to find new duals, then checks them by the same exact arithmetic.
"""
from fractions import Fraction as F
from math import comb
from pathlib import Path
import json,sys
import numpy as np
import r25_flat_dense_refined as base
from r25_dense_four_weight import LEFT,RIGHT,CAP,TILT
TARGET=F(323,500)
PATH=Path(__file__).with_name('r25_dense_deficit_certificates.json')
TILTS=tuple(F(i,32) for i in range(9))
def pre(m,k,t):
    d=1-m/2
    return (1-t)*d+t*(F(1,2)+m/4)+(F(1,2)-t)*k*(m-d)/4
def controls(data,left,right):
    den,coeff,sizes=data
    vmax=np.maximum(1000*coeff[...,0]+left*coeff[...,1],1000*coeff[...,0]+right*coeff[...,1]).min(axis=2)
    assert max(abs(int(coeff.max())),abs(int(coeff.min())))*4000 < 2**61
    m,n=F(left,1000),F(right,1000)
    out={}
    for t in TILTS:
        j=min(1,int(8*t));f=8*t-j
        assert int(np.abs(vmax).max())*f.denominator < 2**61
        blend=(f.denominator-f.numerator)*vmax[:,j]+f.numerator*vmax[:,j+1]
        raw=((3-6*t)*F(48,5)+6+60*t-6*m)/48
        assert n+14*F(9,16)<=F(48,5)
        for k in (2,3,4):
            vec=F(int(blend[sizes==k].max()),1000*int(den)*f.denominator)
            out[t,k]=max(raw,vec)
    if m>=LEFT and n<=RIGHT:
        out[TILT,4]=CAP
    return out
N=21
def lp(m,n,a,b,local,outside_slack=F(0),direct_tilts=None):
    # Variables are the five count probabilities, the five kernel deficits,
    # five low and five high outside deficits, and the proposed global score.
    rows=[];rhs=[]
    def add(vals,c=F(0)):
        r=[F(0)]*N
        for j,x in vals:r[j]+=x
        rows.append(r);rhs.append(c)
    def cf(j,h):return comb(j,h) if j>=h else 0
    for deg in range(4):
        for same in (0,1):
            ll,rr=(a,b)if same else(1-b,1-a)
            cc=[cf(k if same else 4-k,deg)for k in range(5)]
            add(enumerate(cc),comb(4,deg)*rr**deg)
            add(enumerate([-i for i in cc]),-comb(4,deg)*ll**deg)
    add([(4,-1)],-a**4);add([(4,1)],b**3);add([(0,1)],(1-a)**3)
    # A zero-high sample has no outside high deficit. When all four are
    # high the outside low deficit vanishes.
    add([(15,1)]);add([(14,1)])
    for t,k in local:
        need=min(pre(x,k,t)for x in (m,n))-local[t,k]
        if need>0:
            add([(k,need),(5+k,-F(1,6)),(10+k,-(F(1,2)-t)/4),(15+k,-(F(1,2)-t)/4)])
    # Marking one of the four outside points leaves each pair of other
    # points conditionally independent and uniform on the outside coset.
    for deg in (1,2):
        for start,offset in ((10,0),(15,1)):
            vals=[cf(k-offset,deg)for k in range(5)]
            add([(start+k,v-comb(3,deg)*b**deg)for k,v in enumerate(vals)])
            add([(start+k,comb(3,deg)*a**deg-v)for k,v in enumerate(vals)])
    add([(5+k,k-4*b)for k in range(5)]);add([(5+k,4*a-k)for k in range(5)])
    # Conditional on a kernel direction, the two translated C pairs are independent.
    low,high=2*a-1,b
    b2=[comb(k,2) for k in range(5)]
    b3=[comb(k,3) for k in range(5)]
    add([(5+k,b3[k]-2*b*b2[k]+8*a**3) for k in range(5)])
    add([(5+k,-b3[k]+2*a*b2[k]-8*b**3) for k in range(5)])
    add([(5+k,b2[k]-4*b*b-2*b) for k in range(5)])
    add([(5+k,4*a*a+2*low-b2[k]) for k in range(5)])
    add([(5+k,int(k==4)-(low+high)*(F(b2[k],2)-2*a*a)+low*high) for k in range(5)])
    for i in range(5):
        off=low+(high-low)*F(i,4)
        add([(5+k,2*off*(F(b2[k],2)-2*b*b)-off*off-int(k==4)) for k in range(5)])
    # The mean unsigned C pair score is <=u. Use the weakest endpoint lower bound for the required deficit.
    need=min(4*(1-x/2+a*(3*x/2-1)-(F(1,2)+x/4))for x in (m,n))
    add([(10+k,-1) for k in range(10)],-need+4*outside_slack)
    if direct_tilts is None:
        direct_tilts=(F(0),TILT) if (TILT,4) in local else (F(0),)
    for t in direct_tilts:
        vals=[(20,1)]
        for k in range(5):
            if t and k==4:
                vals.append((k,-local[t,4]))
            else:
                vals.extend([(k,-max(pre(x,k,t)for x in (m,n))),
                             (5+k,F(1,6)),(10+k,(F(1,2)-t)/4),(15+k,(F(1,2)-t)/4)])
        add(vals,t*outside_slack)
    return rows,rhs
def certify(rows,rhs,cert):
    # Positive residuals cost at most their coefficients times the listed
    # variable bounds. Each signed pair score is at least -7.
    res=[F(0)]*20+[F(1)];v=F(0)
    for i,z in cert.items():
        i=int(i);z=F(z);assert z>=0
        v+=z*rhs[i]
        for j,x in enumerate(rows[i]):res[j]-=z*x
    return v+sum(max(z,0)*cap for z,cap in zip(res,[1]*5+[30]*5+[40]*10+[1]))
def discover(rows,rhs):
    from scipy.optimize import linprog
    sol=linprog([0]*20+[-1],A_ub=np.array(rows,dtype=float),b_ub=np.array(rhs,dtype=float),bounds=(0,None),method='highs')
    if not sol.success:
        # Empty parameter rectangles still admit an upper-bound certificate.
        # An auxiliary slack provides a dual candidate for the exact replay.
        mat=np.column_stack((np.array(rows,dtype=float),-np.ones(len(rows))))
        sol=linprog([0]*20+[-1,10000],A_ub=mat,b_ub=np.array(rhs,dtype=float),bounds=(0,None),method='highs')
    assert sol.success,sol.message
    return {j:str(F(-float(v)).limit_denominator(10**6))for j,v in enumerate(sol.ineqlin.marginals) if v < -1e-10}
def run(generate):
    data=base.build()
    saved={} if generate else json.loads(PATH.read_text())
    passed=0;worst=F(0)
    def process(left,right,source):
        nonlocal passed,worst
        m,n=F(left,1000),F(right,1000)
        def test(a,b,level):
            nonlocal passed,worst
            key='/'.join(map(str,(left,right,a,b)))
            rows,rhs=lp(m,n,a,b,source)
            if generate:z=discover(rows,rhs)
            elif key in saved:z=saved[key]
            else:z=None
            if z is not None:
                upper=certify(rows,rhs,z)
                if upper<=TARGET:
                    if generate:saved[key]=z
                    passed+=1;worst=max(worst,upper);return
                if not generate:raise AssertionError((key,upper))
            assert level<15,(m,n,a,b,float(upper)if z is not None else None)
            mid=(a+b)/2;test(a,mid,level+1);test(mid,b,level+1)
        test(F(1,2),F(1),0)
    # Keep m-endpoint uncertainty small relative to the worst local margin.
    for x in range(703,832):
        process(x,x+1,controls(data,x,x+1))
        if generate and x%10==0:print(x,passed,float(worst),flush=True)
    assert passed==len(saved)
    if not generate:
        assert passed == 1271
    if generate:PATH.write_text(json.dumps(saved,separators=(',',':'))+'\n')
    print('Dense deficit certificate',passed,'boxes, worst',worst,'under',TARGET,flush=True)
if __name__=='__main__':run('--generate' in sys.argv)
