"""Affine four-point concentration and clipped bounds for the six central four-high flags."""
from fractions import Fraction as F
from functools import lru_cache
import json

from r24_flat_verify import lift,physical
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_kernel import ORDINARY,REGIMES
from r26_dense_conditional import constraints,parity_rows
from r26_dense_kernel_type import inner_type
from r26_dense_outer_clip import tilted_line
from r26_dense_signed_marks import CENTER_CAP,CENTER_START,CENTER_END

START,MID,END=F(77,100),F(4,5),F(22,25)
ORDINARY_CAP=F(5,8)
CRITICAL={(15,):9,(1,14):15,(1,490):2313,(1,2,12):13107,(1,2,1640):3855,(1,10,1636):3855}


CRITICAL_TILTS=((F(0),F(1,2),F(1,6)),(F(2,15),F(19,30),F(0)),
                (F(1,6),F(2,3),-F(1,24)))


def ordinary_cap(m,n):
    """Clipped cap on all 896 noncritical four-high flags."""
    assert START<=m<=n<=END
    return ORDINARY_CAP


def critical_cap(m,n):
    """Upper bound for the six central marked types, valid on the entire box."""
    assert START<=m<=n<=END
    return min(F(1,2)+n/6,F(2,3)-m/24,F(19,30))


def critical_probability(m,n,p,target):
    """Bound six-flag probability in the branch mu-star <= 1/2+M/4.

    Use the lower endpoint p for the high density. The quantity z, including
    the case of nonpositive intersection density, is a lower bound on the
    affine approximation error whenever four-point failure is below 1/6.
    """
    assert F(1,2)<m<=n<=1 and 0<=p<=1 and target>=F(5,8)
    excess=2*target-F(5,4)
    distances=[(excess-(1-x)*(1-p)/2)/(x-F(1,2)) for x in (m,n)]
    z=max(F(0),min(F(1,6),p-F(1,2),*distances))
    failure=4*z-12*z*z+8*z**3
    return F(6,7)-F(5,7)*min(F(1,6),failure)

def near_full_bound(m,n,p,target,raw=None):
    """Uniform score upper assuming S>target, exterior density at least p, and mu-star<=u."""
    assert START<=m<=n<=END and 0<=p<=1
    c=critical_probability(m,n,p,target)
    # For j<4 the elementary raw-score excess over 5/8 is at most (4-j)M/16.
    base=[]
    for k in range(4):
        cap=max(1-x/2+k*(3*x/2-1)/8 for x in (m,n))
        if raw is not None and (F(0),k) in raw:cap=min(cap,raw[F(0),k])
        base.append(max(F(0),cap-ORDINARY_CAP)/(4-k))
    loss=4*(1-p)*max(base)
    values=[]
    for tilt,b,s in CRITICAL_TILTS:
        bmax=b+max(s*m,s*n)
        values.append(ORDINARY_CAP+(bmax-ORDINARY_CAP)*c/(1-2*tilt+2*tilt*c)+loss)
    return min(values)


@lru_cache(None)
def verify():
    assert CENTER_START<=START<=MID<=END<=CENTER_END and CENTER_CAP<=ORDINARY_CAP
    faces=[sum(1<<i for i in range(8) if (i&normal).bit_count()%2==bit)
           for normal in range(1,8) for bit in (0,1)]
    fails=[sum((word&face).bit_count()%2 for face in faces) for word in range(256)]
    assert fails.count(0)==16 and min(k for k in fails if k)==7
    cert=json.loads(ORDINARY.read_text());a,h=1,8;pairs=[(v,v+1) for v in range(2,16,2)]
    normals,rhs=constraints(a,pairs,[3,4,5,6]);hk=[F(1,6) if 2<=v<=7 else F(0) for v in range(1,16)]
    ck=[F(1,8) if v>=8 else F(0) for v in range(1,16)]
    mask=sum(1<<(v-1) for v in (8,10,12,14));seen=set();counts=[0]*4
    for basis,kind in four_high_orbits():
        if kind=='new-signed':
            assert basis not in CRITICAL;counts[0]+=1;continue
        key=','.join(map(str,basis))
        records=[cert[f'{j}/{key}'] for j in range(len(REGIMES)) if f'{j}/{key}' in cert]
        if 'no-cover' in records:
            assert not physical(basis);counts[1]+=1;continue
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        raw=((leader+2)/16,-F(1,8)) if kind!='old-signed' else ((14*F(9,16)+2)/16,-F(1,16))
        lines=[raw,(F(3,4),-F(1,8))];tilted=set()
        for st,rec in records:
            z=[F(rec.get(str(i),0)) for i in range(24)]
            coeff=tilted_line(rows,normals,rhs,a,hk,ck,0,F(0),z,F(st))
            lines.append(coeff);tilted.add((F(st),*coeff))
        critical=basis in CRITICAL
        if critical:
            # This is the affine four-point test on the exterior representative
            # function: the four representatives themselves sum to zero.
            assert inner_type(basis,a,h)==CRITICAL[basis] and physical(basis)
            assert set(CRITICAL_TILTS)<=tilted
            assert not any((lift(s)&mask).bit_count()%2 for s in basis)
            seen.add(basis)
        for lo,hi,c,s in ((START,MID,F(1,2),F(1,6)),(MID,END,F(2,3),-F(1,24))):
            if not critical:c,s=ORDINARY_CAP,F(0)
            assert min(max(x-c+(y-s)*m for m in (lo,hi)) for x,y in lines)<=0,(key,lo,hi)
        counts[2+int(critical)]+=1
    assert seen==set(CRITICAL) and sum(counts)==902
    print('Central continuous four-high bounds verified on all 902 orbits.',counts,flush=True)
    for p,target in ((F(497,500),F(633,1000)),(F(999,1000),F(79,125))):
        upper=max(near_full_bound(F(i,10000),F(i+1,10000),p,target)
                  for i in range(int(START*10000),int(END*10000)))
        assert upper<target
        print('Uniform near-full bound:',p,target,upper,flush=True)


if __name__=='__main__':verify()
