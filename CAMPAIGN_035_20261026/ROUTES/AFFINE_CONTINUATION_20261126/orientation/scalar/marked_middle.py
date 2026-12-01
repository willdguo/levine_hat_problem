"""Rational middle/diffuse triangular-wave proof for the marked scalar bound."""
from fractions import Fraction as F
from math import isqrt
from functools import lru_cache
from pathlib import Path
import json
from middle_cf import S,PI_HI,PI_LO,cosine,mul,ceildiv,ceilroot
G=2**18
E=4096
H=F(23,10)
LAM=F(3,5)
K2=F(32,45)
def sf(x): return x.numerator*S//x.denominator
def sc(x): return ceildiv(x.numerator*S,x.denominator)

@lru_cache(None)
def exponent(i,pi=True):
    # >= exp(-t^2/2), t=(pi or 1)*i/E; interval argument was rounded down.
    if not i:return S
    numer,den=(PI_LO.numerator,PI_LO.denominator) if pi else (1,1)
    a=i*i*numer*numer
    d=256*E*E*den*den
    return ceildiv(S*d**128,(d+a)**128)

def exp_from(tnum,tden,pi=True):
    return exponent(min((2 if pi else 10)*E,max(0,(tnum*E)//tden)),pi)

@lru_cache(maxsize=50000)
def sqrt_grid(num,den):
    return isqrt((num*E*E)//den)
def lattice_cap(k,s,B,odd):
    # u/pi=k*s/(G*B), squared projected radii 2j or 2j+2/3.
    num=k*s;den=B*G
    j=max(0,(3*num*num-2*odd*den*den)//(6*den*den))
    xlo=num*E//den
    xhi=ceildiv(num*E,den)
    gap=3*E
    for jj in (j,j+1):
        z=sqrt_grid(6*jj+2*odd,3)
        gap=min(gap,max(0,z-xhi,xlo-(z+1)))
    return exponent(min(2*E,gap))

def tail(Nhi,B):
    # Nhi and B in signed-sum units, not normalized. All three terms increase
    # upon increasing variance bound; independently lower bound each threshold.
    z=Nhi
    ans=4*z*z/B*F(exp_from((B/z).numerator,(B/z).denominator,False),S)
    for shift in (H*z,-H*(z-F(1,S))):
        gap=B-shift
        assert gap>0
        v=gap/z
        ans+=2*LAM*z*z/gap*F(exp_from(v.numerator,v.denominator,False),S)
    return ans

def diffuse():
    B=F(57,8)
    # For all individual coefficients <=1/2, positive arguments up through k=7.
    total=F(0)
    for k in (1,3,5,7):
        arg=F(k,2)/B
        low=F(max(0,cosine(arg.numerator,arg.denominator)[0]),S)**4
        phase=k*H/B
        w=1+LAM*F(cosine(phase.numerator,phase.denominator)[0],S)
        total+=w*(low+F(1,8))/(k*k)
    # tail() expects z-1/S <= true sigma <= z.
    return F(9,8)*((1+LAM)*B/2-LAM*H)-4*B/PI_HI**2*total+tail(1+F(1,S),B)

def node(a,s,delta_s,B,last,limit):
    # Unnormalized head (1,-a/G,-(1-a/G)), tail s/G.
    v2=G*G+a*a+(G-a)**2+s*s
    nlo=isqrt(v2*S*S)//G
    Nlo=F(nlo,S);Nhi=F(nlo+1,S)
    cap=min(G+delta_s,ceilroot(ceildiv(2*s*s,3)))
    full,rem=divmod(s*s,cap*cap) if cap else (0,0)
    residual=ceilroot(rem)
    total=0
    const=F(9,8)*((1+LAM)*B/2-LAM*H*Nlo)+tail(Nhi,F(B))
    for k in range(1,last+1,2):
        hl,hu=mul(mul(cosine(k,B),cosine(k*a,G*B)),cosine(k*(G-a),G*B))
        if 2*k*cap<=G*B:
            if hl>=0:
                val=max(0,cosine(k*residual,G*B)[0])
                c=max(0,cosine(k*cap,G*B)[0])
                for _ in range(full): val=val*c//S
                low=hl*val//S
            else:
                low=hl*exp_from(k*s,G*B)//S
        else:
            low=min(min(0,hl)*lattice_cap(k,s,B,0)//S,
                    -ceildiv(max(0,hu)*lattice_cap(k,s,B,1),8*S))
        low=max(low,-(S//8))
        # The shift is k*h*N/B, with N known to within 1/S.
        zlo=cosine(k*23*nlo,10*S*B)[0]-ceildiv(4*k*23,10*B)
        weight=S+(3*zlo)//5
        assert weight>0
        total+=weight*(low+S//8)//(S*k*k)
        if k in (11,31,71,151,last):
            upper=(const-4*B*F(total,S)/PI_HI**2)/Nlo
            if upper<=limit:return upper
    return upper

def verify():
    d=diffuse()
    assert d*d<K2
    bounds=[(0,G//2,0,2*G,0)]
    settled=excluded=depth=0; used={}
    # Rational lower bound to sqrt(32/45).
    kval=F(84327404,10**8)
    assert kval*kval<K2
    while bounds:
        a,b,r,s,level=bounds.pop()
        lo=G*G+b*b+(G-b)**2+r*r
        hi=G*G+a*a+(G-a)**2+s*s
        if lo>4*G*G or hi*151**2<200**2*G*G:
            excluded+=1;continue
        if level<6:
            bound=False
        else:
            x=(a+b)//2;y=(r+s)//2
            da=max(b-x,x-a); ds=max(s-y,y-r)
            err=F(4,3)*ceilroot(2*da*da+ds*ds)/G
            bound=False
            for B,last in [(10,151),(11,151),(12,151),(10,511)]:
                v=node(x,y,ds,B,last,kval-err)
                if v+err<=kval:
                    used[f'{B},{last}']=used.get(f'{B},{last}',0)+1
                    bound=True;break
        if bound:
            settled+=1;depth=max(depth,level);continue
        if s-r>=b-a:
            mid=(r+s)//2
            if mid==r:raise ArithmeticError((a,b,r,s,level,v+err))
            bounds.extend([(a,b,r,mid,level+1),(a,b,mid,s,level+1)])
        else:
            mid=(a+b)//2
            if mid==a:raise ArithmeticError((a,b,r,s,level,v+err))
            bounds.extend([(a,mid,r,s,level+1),(mid,b,r,s,level+1)])
    ret=dict(middle=['1/2','151/200'],hinge=str(H),weight=str(LAM),diffuse_upper=str(d),
             normalized_target_lower=str(kval),covered_nodes=settled,outside=excluded,
             max_depth=depth,period_frequencies=used)
    print(ret,flush=True)
    (Path(__file__).parent/'marked_middle_receipt.json').write_text(json.dumps(ret,indent=2)+'\n')
if __name__=='__main__': verify()
