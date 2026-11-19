"""Exact clipped bounds when two or three exterior positions are high."""

import argparse
from collections import Counter
from fractions import Fraction as F
from math import isqrt
import json

from r24_anchor_verify import ROOT, flags, linear_group
from r24_flat_verify import SIMPLEX, lift, physical
from r25_signed_dense_kernel import ORDINARY, REGIMES
from r26_dense_conditional import constraints, parity_rows
from r26_dense_four_central import CRITICAL_TILTS, critical_probability
from r26_dense_kernel_type import inner_type
from r26_dense_outer_clip import SIGNED, STORE, tilted_line
from r26_dense_signed_marks import CENTERED, CENTER_START, CENTER_END, CENTER_CAP
from r26_flat_erasure import odd_four_floor
from r26_inverse_overlap import EXCEPTIONS, canonical_space, local_spaces, permute_word

START, END, CAP = F(77,100), F(22,25), F(5,8)
LAM = F(1,4)
EXTRA = '3,9,17,2016/1/8/4,5,6'
SUPPLEMENT = ROOT / 'r26_dense_declare_low.json'
SIGNED_THREE = {'1,2,92/1/4', '1,2,92/2/8', '3,5,88/2/8'}
SIGNED_TWO = SIGNED_THREE | {'1,2,92/1/8','1,2,92/2/9','1,2,92/2/5','3,5,88/2/9'}


def missing(lines, m, n, cap=CAP):
    """Return a point in the open gap between the two closed covered intervals."""
    left, right = None, None
    for b,s in lines:
        if s == 0:
            if b <= cap:
                return None
            continue
        cut = (cap-b)/s
        if s > 0:
            left = cut if left is None else max(left,cut)
        else:
            right = cut if right is None else min(right,cut)
    if (left is not None and n<=left) or (right is not None and right<=m):
        return None
    if left is not None and right is not None and right<=left:
        return None
    return (max(m,left) if left is not None else m)/2 + (min(n,right) if right is not None else n)/2


def weights(anchor, normal, pairs, selected, lam):
    H = [F(1,6) if v!=anchor and (v&normal).bit_count()%2==0 else F(0) for v in range(1,16)]
    C = [F(0)]*15
    for j,(v,w) in enumerate(pairs):
        if (v&normal).bit_count()%2:
            C[v-1] = C[w-1] = F(1,8) + (lam/2 if j not in selected else 0)
    return H,C


def verify_critical_tilts():
    # All three supporting inequalities are independent of the exterior marks.
    records=json.loads(ORDINARY.read_text())
    pairs=[(v,v+1) for v in range(2,16,2)]
    selected=[3,4,5,6]; normals,rhs=constraints(1,pairs,selected)
    hk,ck=weights(1,8,pairs,selected,F(0))
    for basis in EXCEPTIONS:
        key=','.join(map(str,basis)); supports=set(); rows=parity_rows(basis)
        for j in range(len(REGIMES)):
            record=records.get(f'{j}/{key}')
            if not record:
                continue
            st,rec=record
            if any(int(i)>=20 for i in rec):
                continue
            z=[F(rec.get(str(i),0)) for i in range(24)]
            coeff=tilted_line(rows,normals,rhs,1,hk,ck,0,F(0),z,F(st))
            supports.add((F(st),*coeff))
        assert set(CRITICAL_TILTS)<=supports, basis


def verify_affine_failure():
    """In an 8-point affine cube with seven failed planes, at most six are critical."""
    faces=[sum(1<<i for i in range(8) if (i&h).bit_count()%2==b)
           for h in range(1,8) for b in (0,1)]
    point_stars={sum(1<<j for j,face in enumerate(faces) if face>>i&1)
                 for i in range(8)}
    results=[sum(((mask&face).bit_count()%2)<<j for j,face in enumerate(faces))
             for mask in range(256)]
    assert results.count(0)==16
    assert min(v.bit_count() for v in results if v)==7
    assert {v for v in results if v.bit_count()==7}==point_stars
    # Within one such vector-valued cube, all nonzero coordinate failure
    # supports coincide with the very same point star. Flipping this point
    # in each of those coordinates leaves an affine vector map. If all seven
    # planes avoiding that point are critical, every exterior representative
    # on the punctured cube is matched. Hence both candidate physical sum
    # tests at a pair of points depend only on their direction there.
    # Every one of the seven quotient direction lines would contain exactly
    # two marked directions, whereas each direction belongs to three lines.
    lines=[tuple(i for i in range(1,8) if not (i&h).bit_count()%2) for h in range(1,8)]
    assert all(sum(i in line for line in lines)==3 for i in range(1,8)) and 14%3
    # For at least eight failures F the elementary bound 14-F suffices.
    assert all(14-k<=12-3*F(k,4) for k in range(8,15))


def verify(generate=False):
    ordinary=json.loads(STORE.read_text()); supplementary={} if generate else json.loads(SUPPLEMENT.read_text())
    signed=set(json.loads(SIGNED.read_text())); standard=set(local_spaces()); group=linear_group()
    perms={}; counts=Counter(); used=set()
    for key,tag in json.loads((ROOT/'r24_flat_certificates.json').read_text()).items():
        if tag in ('signed','no-cover'):
            continue
        basis=tuple(map(int,key.split(',')))
        if not physical(basis):
            continue
        rows=parity_rows(basis)
        lead=F(int(rows.sum(2).max(1).sum()),len(rows))
        full=[lift(s) for s in basis]+[SIMPLEX[i] for i in (1,2,4,8)]
        for a,pairs,selected in flags(basis,group):
            k=len(selected)
            if k not in (2,3):
                continue
            normals,rhs=constraints(a,pairs,selected)
            highs={v for i in selected for v in pairs[i]}
            for h in range(1,16):
                outside=[v for v in range(16) if (v&h).bit_count()%2]
                if a in outside or not highs.issubset(outside):
                    continue
                mark=f'{key}/{a}/{h}'; label=mark+'/'+','.join(map(str,selected))
                if mark in signed:
                    assert mark in (SIGNED_THREE if k==3 else SIGNED_TWO)
                    counts[k,'signed']+=1
                    continue
                if (a,h) not in perms:
                    valid=group[(group[:,a]==1) & (group[:,outside]>=8).all(axis=1)]
                    assert len(valid)==192
                    perms[a,h]=valid[0]
                space=canonical_space(permute_word(w,perms[a,h]) for w in full)
                if space in standard:
                    counts[k,'critical']+=1
                    continue
                extra=label==EXTRA
                if extra:
                    assert inner_type(basis,a,h)==3855
                counts[k,'extra' if extra else 'ordinary']+=1
                for lam in ((LAM,F(1,2)) if extra else (LAM,)):
                    def unpack(rec):
                        tilt,d=rec
                        z=[F(d.get(str(i),0)) for i in range(24)]
                        return tilted_line(rows,normals,rhs,a,hk,ck,4-k,lam,z,F(tilt))
                    hk,ck=weights(a,h,pairs,selected,lam)
                    name=f'{lam}/{label}'
                    base=[((lead+2)/16,-F(1,8)),(1-F(k,8),-F(1,2)+F(3*k,16)),(F(3,4),-F(1,8))]
                    existing=ordinary.get(name,[])
                    if extra:
                        # Unclipped cap 3/4 - M/8 - lambda/16. Linear
                        # interpolation preserves the cap between the two weights.
                        base=[]
                        existing=[r for r in existing if F(r[0])==0]
                    lines=base+[unpack(r) for r in existing]
                    new=supplementary.get(name,[])
                    if new:
                        assert not extra or all(F(r[0])==0 for r in new)
                        used.add(name)
                        lines.extend(unpack(r) for r in new)
                    target=F(3,4)-lam/16 if extra else CAP
                    slope=-F(1,8) if extra else F(0)
                    while True:
                        point=missing([(b,s-slope) for b,s in lines],START,END,target)
                        if point is None:
                            break
                        assert generate,(name,point)
                        from r26_dense_outer_clip import discover
                        z,t=discover(rows,normals,rhs,a,hk,ck,k,lam,point)
                        rec=[str(t),{str(i):str(x) for i,x in enumerate(z) if x}]
                        assert rec not in new and (not extra or t==0)
                        b,s=unpack(rec)
                        assert b+(s-slope)*point<=target,(name,point,b,s)
                        new.append(rec); lines.append((b,s))
                        supplementary[name]=new;used.add(name)
    assert all(sum(num for (size,tag),num in counts.items() if size==k)==total
               for k,total in ((2,2230),(3,497)))
    assert counts[2,'critical']==14 and counts[3,'critical']==6 and counts[3,'extra']==1
    assert used==set(supplementary)
    if generate:
        SUPPLEMENT.write_text(json.dumps(supplementary,separators=(',',':'))+'\n')
    verify_critical_tilts()
    verify_affine_failure()
    # Outside the leader catalogue the 15-score sum is at most 19/2.
    # The two legacy signed exceptional orbits satisfy the 14-score bound 14*9/16.
    assert (F(19,2)+2-2*START)/16<=CAP and (14*F(9,16)+2-START)/16<=CAP
    assert CENTER_START<=START<=END<=CENTER_END and CENTER_CAP<=CAP
    print('Verified all two- and three-high flags:',dict(counts),'supplemental records:',len(supplementary),flush=True)


def verify_signed():
    from r26_dense_signed_marks import verify as replay
    replay(CENTERED,START,END,CAP)
    replay(SIGNED,START,END,F(119,192),only={'1,2,92/1/4'})
    replay(SIGNED,START,END,F(121,192),only=SIGNED_TWO-SIGNED_THREE)


def all_failure_floor(odd,q):
    """Count failed planes with a low base and two specified other points high."""
    if odd==0 or q==0:
        return odd
    sq=max(F(0),q*q-odd)
    scale=1<<36
    floor=isqrt((sq.numerator*scale*scale)//sq.denominator)
    root=F(floor,scale)
    if root*root<sq:
        root+=F(1,scale)
    return odd+4*(1-q)*max(F(0),q-root)


def jensen_rows(m,n,p,q,target,local=None):
    """Return global rows of width 21, valid when the high-only mean is <=u.

    At a fixed kernel flag write J=(H+mu_s)/2. If J>5/8, then
    H+u>2*(5/8), so an ordinary clipped bound transfers to the actual
    exterior score of that extension. On a structural extension of the six
    critical types, j<=B+t(C-u)<=B+2t(j-J). If its conditional probability
    is c, averaging gives J<=5/8+(B-5/8)c/(1-2t+2tc)+cost. The last
    coefficient on the nonnegative cost is relaxed from (1-2t)/(1-2t+2tc).
    The displayed fraction is increasing and concave in c. The same result
    holds if J<=5/8 since B>=5/8 on this range.
    """
    if not START<=m<=n<=END:
        return [],[]
    # Every failed four-high test is also a failed unrestricted four-point
    # test. On a cube with F failed planes at most 12-3F/4 are critical.
    odd=odd_four_floor(m,n,p,q,target)
    old=critical_probability(m,n,p,target)
    failure=max(all_failure_floor(odd,q),(F(6,7)-old)*F(7,5))
    c=min(F(3,4),F(6,7)-F(3,4)*failure)
    raw=[]
    for k in range(4):
        val=max(1-x/2+k*(3*x/2-1)/8 for x in (m,n))
        if local is not None and (F(0),k) in local:
            val=min(val,local[F(0),k])
        raw.append(max(F(0),val-CAP))
    # For k=2, a signed exceptional mark costs up to 1/192; for k=3
    # the extra 3855 class admits the two alternative unclipped prices.
    cost2=(((2,raw[2]),),((2,F(1,192)),(12,F(1,8))))
    cost3=(((3,raw[3]),),((13,max(F(1,8),1-m)),),
           ((3,max(F(0),F(7,64)-m/8)),(13,F(1,8))))
    rows=[]; rhs=[]
    for t,b,s in CRITICAL_TILTS:
        bound=b+max(s*m,s*n)
        assert bound>=CAP
        ceiling=CAP+(bound-CAP)*c/(1-2*t+2*t*c)
        for two in cost2:
            for three in cost3:
                row=[F(0)]*21;row[20]=1
                for i,w in ((0,raw[0]),(1,raw[1]),*two,*three):
                    row[i]-=w
                rows.append(row); rhs.append(ceiling)
    return rows,rhs


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate',action='store_true')
    parser.add_argument('--signed',action='store_true')
    args=parser.parse_args()
    verify(args.generate)
    if args.signed:
        verify_signed()
