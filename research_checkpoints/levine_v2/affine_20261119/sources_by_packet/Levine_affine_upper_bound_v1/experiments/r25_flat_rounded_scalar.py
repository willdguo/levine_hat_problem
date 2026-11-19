"""Rational three-variable enclosure for the rounded rank-four extension."""
from fractions import Fraction as F
from math import isqrt


TARGET=F(321,500)
D=2**24


def sqrt_down(x):
    assert x>=0
    return F(isqrt(x.numerator*D*D//x.denominator),D)


def exclude(m,n,p,r,u,v,outside,target=TARGET,sharp=False):
    if sharp and n<=F(381,500) and p>=F(49,50) and v<=F(1,2)+m/4+F(1,1000):
        return True  # The separate dense affine certificate covers this box.
    d=1-m/2;dlo=1-n/2
    de=(1-m)/2;de0=(1-n)/2
    G=(1+n)/2
    if v<=F(1,2)+m/4 or u>min(n,F(3,4)):
        return True
    e=G-u
    # For each actual M and mu, the rounding hypothesis makes the refined
    # error upper bound increasing in p. At this upper p it is affine in M.
    if r>F(1,2):
        e=min(e,max((1-x)/2+(r*(3*x/2-1)+1-x/2-u)/(2*r-1) for x in (m,n)))
    if e<0:
        return True
    L=1+2*e
    if 4*u>1+2*n+2*e or outside and 4*u>3-2*dlo+6*e:
        return True
    f=max(F(0),min(F(1),(F(1,4)-e)/de))
    gap=d+v-2*target
    if gap<=f*de0/2:
        return True
    # Handle the alternative in which every high point uses the maximum's
    # matching type. Its p cannot exceed 3/4.
    if not outside and not sharp:
        bound=max((1-y)*(1-x/2)+y*(1+x)/2-(2*y-1)*(F(3,8)-(1-x)/2)
                  for x in (m,n) for y in (p,r))
        if u<=bound:
            return False
    # Among remaining strategies some other high type occurs. If the top
    # class has mass <=1/2 (or s<=L/2), its scalar average has this cap.
    if not sharp and u<=max((1-y)*(1+n/2)+(y-F(1,2))*L for y in (p,r)):
        return False
    q=(max(F(0),1-(F(1,2)-2*de)/(2*e)) if e else F(0))
    required=max(F(0),de0*(2+min(F(0),3*f-1))-4*gap)
    if required>q*G:
        return True
    xi=required/q if q else F(0)
    if sharp and not outside:
        all_high=max((1-y)*(1-x/2)+y*(1+x)/2-(2*y-1)*(F(3,8)-(1-x)/2)
                     for x in (m,n) for y in (p,r))
        if u<=all_high-xi/4:
            return False
    a=max(F(0),F(3,8)-de0-xi/4)
    c=d-F(1,4)
    # The chosen L, formed with the upper e for this entire box, is a
    # valid common upper bound and can be used on both sides of the square.
    root_argument=p*(L-2*c)/2
    assert root_argument>=0
    correction=max(F(0),sqrt_down(2*a)+F(1,D)-sqrt_down(root_argument))
    gain=correction**2
    if sharp:
        x0=L/2-c
        ymax=max(F(0),n-L/2)
        if 2*a*x0>=p*(x0+ymax)**2:
            gain=min(gain,max(F(0),2*a*ymax/(x0+ymax)-p*ymax))
    ub=max((1-y)*d+y*L/2 for y in (p,r))+gain
    return u>ub


def run(target=TARGET,sharp=False):
    count=depth_max=0
    def visit(m,n,p,r,u,v,outside,depth):
        nonlocal count,depth_max
        if exclude(m,n,p,r,u,v,outside,target,sharp):
            count+=1;depth_max=max(depth_max,depth)
            return
        assert depth<60,(float(m),float(p),float(u),outside)
        widths=(n-m,(r-p)/3,3*(v-u))
        j=widths.index(max(widths))
        lo=[m,p,u];hi=[n,r,v];mid=(lo[j]+hi[j])/2
        h=hi.copy();h[j]=mid
        visit(lo[0],h[0],lo[1],h[1],lo[2],h[2],outside,depth+1)
        l=lo.copy();l[j]=mid
        visit(l[0],hi[0],l[1],hi[1],l[2],hi[2],outside,depth+1)
    # For M>=.88 the basic decoded-hyperplane bound is <=.64.
    for a,b,outside in ((F(1,2),F(3,4),False),(F(3,4),F(1),True)):
        visit(F(92,125),F(22,25),a,b,F(1,2)+F(92,500),F(3,4),outside,0)
    print('Rounded scalar bound',target,'on [0.736,0.880], both density ranges;',
          'narrow exception',sharp,
          count,'rational boxes, maximum depth',depth_max)


if __name__=='__main__':
    run()
