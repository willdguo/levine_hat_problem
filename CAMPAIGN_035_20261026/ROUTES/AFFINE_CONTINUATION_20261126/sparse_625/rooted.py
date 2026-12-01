"""Sparse Fano caps from the pair law at an arbitrary distinguished point."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb


@lru_cache(None)
def initial(r,p):
    assert p.denominator & (p.denominator-1)==0
    if p in (0,1):
        return p
    if p < F(1,2):
        return initial(r,2*p)/2**(r-1)
    a=2*p-1
    if r==3:
        return (1+3*a*a)/4
    return (1+6*a*a+initial(4,a))/8


@lru_cache(6000)
def rows(m,n,deficit,p,q):
    """23 original columns; all arguments are fractions, and p,q are dyadic."""
    hc,lc=4+n,5-m/2
    hi_lex,low_lex=initial(3,q),initial(3,1-2*p)
    def at(w):
        output=[]
        def add(h=None,l=None,prob=None,rhs=0):
            output.append((list(prob or [0]*5)+list(h or [0]*4)+list(l or [0]*5)+[0]*9, rhs))
        add(prob=[0,0,0,0,1],rhs=7*initial(4,q))
        for k in range(5):
            if k:
                add(h=[int(j==k) for j in range(1,5)],prob=[-k*hc*int(j==k) for j in range(5)])
            add(l=[int(j==k) for j in range(5)],prob=[-(7-k)*lc*int(j==k) for j in range(5)])
        for j in range(3):
            for offset,multiplicity,cap in ((17,j,hc),(20,4-j,lc)):
                row=[0]*23
                row[14+j]=-multiplicity*cap
                row[offset+j]=1
                output.append((row,0))
        for complement in (False,True):
            def high(vec):
                if complement:
                    add(h=[-z for z in vec],prob=[0]+[j*hc*f for j,f in enumerate(vec,1)])
                else:
                    add(h=vec)
            high([int(j==4)-4*hi_lex for j in range(1,5)])
            high([int(j==1)-low_lex for j in range(1,5)])
            def low(vec):
                if complement:
                    add(l=[-z for z in vec],prob=[(7-j)*lc*f for j,f in enumerate(vec)])
                else:
                    add(l=vec)
            ix=[F(comb(j,2),3)-4*w*w for j in range(5)]
            iy=[0,0,0,0,F(1,3)]
            ih=[F(comb(j,3),4)-3*w*x for j,x in enumerate(ix)]
            low([y-w*x for x,y in zip(ix,iy)])
            for z in (q/4,q/2,3*q/4,q):
                low([2*z*x-z*z-y for x,y in zip(ix,iy)])
            low([-h for h in ih])
            low([h-hi_lex for h in ih])
            # The complete unweighted integral of the rooted cubic over
            # low points equals w^3 minus the zero-sum fourth moment.
            vec=ih
            pp=[0,0,0,0,lc]
            if complement:
                pp=[a+(7-j)*lc*f for j,(a,f) in enumerate(zip(pp,vec))]
            add(l=[(-z if complement else z) for z in vec],
                prob=pp,rhs=7*lc*w**3)
        # Every high-high pair has the minimum two-high-line deficit.
        # Use weights 1, a_x, and w-a_x where x is the sum of the pair.
        add(h=[-2*w]*4,l=[-x for x in ix],rhs=-7*deficit*w*w)
        add(h=[0,0,0,-F(1,2)],l=[-y for y in iy],prob=[0,0,0,0,deficit])
        add(h=[-2*w*w]*3+[F(1,2)-2*w*w],
            l=[y-w*x for x,y in zip(ix,iy)],prob=[0,0,0,0,-deficit],rhs=-7*deficit*w**3)
        return output
    if p==q:
        terms=at(p)
        return [row for row,bound in terms],[bound for row,bound in terms]
    samples=[at(z) for z in (p,(2*p+q)/3,(p+2*q)/3,q)]
    def lower(*k):
        a,b,c,d=k
        u=(27*b-8*a-d)/F(6)
        v=(27*c-a-8*d)/F(6)
        return min(a,d,(2*u-v)/3,(2*v-u)/3)
    rr=[]; yy=[]
    for samples4 in zip(*samples):
        rr.append([lower(*col) for col in zip(*(row for row,bound in samples4))])
        yy.append(-lower(*(-bound for row,bound in samples4)))
    return rr,yy
