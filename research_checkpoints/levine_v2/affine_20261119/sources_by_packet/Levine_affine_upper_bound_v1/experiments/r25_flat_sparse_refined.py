"""Extended sparse rank-four proof using the additive-energy upper bound."""
from fractions import Fraction as F
import json

import r25_flat_sparse_verify as base
from r24_cap_moments import BASE,DIRECTION


LOW,HIGH = F(177,250),F(91,100)
B3 = ((LOW,F(3,4),(F(15,28),F(1,6))),*base.B3[1:-1],
      (F(21,25),HIGH,(F(5,14),F(5,14))))
B4 = ((LOW,F(23,32),(F(39,56),F(-1,14))),
      (F(23,32),HIGH,(F(2,7),F(1,2))))
PIECES = {2:((LOW,HIGH,base.B2),),3:B3,4:B4}
EXTRA = {
    '3,9,21/8/1,3/3': {i:'1' for i in (1,3,9,11,16,17,23)},
    '3,9,21/11/0,3/3': {i:'1' for i in (0,3,9,14,16,18,23)},
}


def local(minimum=LOW):
    a = base.anchor
    group = a.linear_group()
    stored = json.loads((a.ROOT/'r24_anchor_certificates.json').read_text())
    singles = json.loads((a.ROOT/'r25_flat_sparse_singles.json').read_text())
    catalogue = json.loads((a.ROOT/'r24_flat_certificates.json').read_text())
    assert F(7,10)<=minimum<=LOW
    pieces = {k:((minimum,r,q),*remaining) for k,((l,r,q),*remaining) in PIECES.items()}
    count = n1 = 0
    for name,kind in catalogue.items():
        basis = tuple(map(int,name.split(',')))
        if kind in ('signed','no-cover') or not a.physical(basis):
            continue
        count += sum(base.affine_certificates(basis,a.flags(basis,group),stored,pieces,EXTRA))
        n1 += sum(base.verify_singletons(basis,group,singles,minimum,HIGH,F(127,200)))
    assert (count,n1)==(1741,1110)
    for intervals in pieces.values():
        for left,right,bound in intervals:
            assert base.dominated([(F(24,35),F(-1,14))],bound,left,right)
            assert base.dominated([(F(9,16),F(0))],bound,left,right)
    # For singleton flags outside the catalogue use their raw leader 48/5.
    # Below .71 we use .636 to absorb (48/5-M)/14.
    assert (F(48,5)-minimum)/14 <= F(159,250)
    assert (F(48,5)-F(71,100))/14 == F(127,200)


def moment_score(m,scores,target,clebsch):
    slope = sum(q*z for q,z in zip(scores,DIRECTION))
    const = [sum(q*p[i] for q,p in zip(scores,BASE)) for i in range(4)]
    const[0] -= target
    envelopes = [[v-slope*p/z for v,p in zip(const,poly)] for poly,z in zip(BASE,DIRECTION)
                 if z*slope<=0]
    if slope<=0:
        envelopes.append([const[0],const[1]-const[0],const[2]-const[1],
                          const[3]-const[2],7*slope-const[3]])
    else:
        envelopes.append([*const[:3],const[3]+7*slope])
    for lo,hi in ((F(0),F(1,4)),(F(1,4),F(19,64)),(F(19,64),F(5,16))):
        loc = list(envelopes)
        if slope>0 and lo>=F(1,4):
            # 1/64 + (3/2)(w-1/4)^2 + (w-1/4)^3.
            lex = (F(3,32),F(-9,16),F(3,4),F(1))
            loc.append([v+7*slope*x for v,x in zip(const,lex)])
            if clebsch:
                loc.append([const[0]+slope*F(455,4096),*const[1:]])
        if slope<0 and lo>=F(19,64) and clebsch:
            loc.append([*const,slope*F(7*208,125)])
        grid = [lo+(hi-lo)*i/32 for i in range(33)]
        for a,b in zip(grid,grid[1:]):
            assert min(base.bernstein(p,a,b) for p in loc)<=0, (m,a,b,target)


def verify(target,upper,clebsch):
    lower = LOW
    singleton_sections = ((LOW,F(71,100),(F(159,250),F(0))),
                          (F(71,100),F(311,400),(F(127,200),F(0))),
                          (F(311,400),HIGH,(F(6,7),F(-2,7))))
    for l3,r3,q3 in B3:
        for l4,r4,q4 in B4:
            for l1,r1,q1 in singleton_sections:
                left,right = max(lower,l3,l4,l1),min(upper,r3,r4,r1)
                if left>right:
                    continue
                for m in (left,right):
                    scores = [1-m/2,base.at(q1,m),base.at(base.B2,m),base.at(q3,m),base.at(q4,m)]
                    moment_score(m,scores,target,clebsch)
    print('Sparse score <=',target,'for',lower,'<= M <=',upper,'Clebsch refinement:',clebsch)


if __name__=='__main__':
    local(F(7,10))
    verify(F(1299,2000),F(451,500),False)
    verify(F(1297,2000),F(453,500),True)
