"""Exact large-head step for the marked scalar induction, using dyadic boxes."""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import hashlib
import json

from large_stoploss import S, T, stop_table, sqrt_up


H = F(23, 10)
LAMBDA = F(3, 5)
K2 = F(32, 45)
MINIMUM_B = F(151, 200)
D = 2**23


def sqrt_down(q):
    return F(isqrt(q.numerator * S * S // q.denominator), S)


def relative(t):
    """Upper bound H_t/H_H at a lower threshold t; None when t<H."""
    if t < H:
        return None
    gap = t-H
    if not gap:
        return F(1)
    disc = (H-3*gap)**2 + 16*H*gap
    lo = (3*gap-H+sqrt_down(disc))/4
    hi = (3*gap-H+sqrt_up(disc))/4
    assert lo > 0
    return min(F(1),2*(hi-gap)/((H+lo)*lo*lo))


def verify():
    absolute = [F(v,S) for v in stop_table()]
    ratios = [relative(F(i,T)) for i in range(len(absolute))]
    tail_mark_cap = absolute[int(H*T)]
    k_up = sqrt_up(K2)
    boxes = [(0,D//2,0,D,0)]
    states = dict(excluded=0, sharp=0, residual=0, depth=0)
    while boxes:
        a,b,l,r,depth = boxes.pop()
        n2 = F(D*D + b*b + (D-b)**2+l*l,D*D)
        if MINIMUM_B**2*n2>1:
            states['excluded'] += 1
            continue
        lower_hn = H*sqrt_down(n2)
        heads = [(0,0),(2*a,2*b),(2*(D-b),2*(D-a)),(2*D,2*D)]
        terms = []
        def term(x,w):
            assert x>=0
            index = min(len(absolute)-1,int(x*T*D/r))
            terms.append((w,absolute[index],ratios[index]))
        for lo,hi in heads[1:]:
            term(F(lo,D),F(1,4))
        for lo,hi in heads:
            term(lower_hn-F(hi,D), LAMBDA/8)
            term(lower_hn+F(lo,D), LAMBDA/8)
        states['depth'] = max(states['depth'],depth)
        if all(ratio is not None for _,_,ratio in terms):
            slopes=sum(w*ratio for w,_,ratio in terms)
            if slopes <= LAMBDA/4:
                states['sharp'] += 1
                continue
        # The affine upper envelope is concave piecewise linear in the
        # unknown tail mark. Its maximum is attained at an endpoint or kink.
        knots = {F(0),tail_mark_cap}
        for _,cap,ratio in terms:
            if ratio is not None and ratio>0 and cap<=ratio*tail_mark_cap:
                knots.add(cap/ratio)
        def upper_mark(x):
            return sum(w*(cap if ratio is None else min(cap,ratio*x))
                       for w,cap,ratio in terms)-LAMBDA*x/4
        extra = max(upper_mark(x) for x in knots)
        assert extra>=0
        bound = 1+F(r,D)*(k_up/4+extra)
        if bound**2 <= K2*n2:
            states['residual'] += 1
            continue
        if r-l>=b-a:
            mid=(l+r)//2
            assert mid>l,(a,b,l,r,depth)
            boxes.extend([(a,b,l,mid,depth+1),(a,b,mid,r,depth+1)])
        else:
            mid=(a+b)//2
            assert mid>a,(a,b,l,r,depth)
            boxes.extend([(a,mid,l,r,depth+1),(mid,b,l,r,depth+1)])
    here=Path(__file__).resolve()
    digest=lambda path:hashlib.sha256(path.read_bytes()).hexdigest()
    report=dict(method='sharp marked induction, large head only',minimum_b=str(MINIMUM_B),
                K_squared=str(K2),hinge=str(H),mark_weight=str(LAMBDA),dyadic_denominator=D,
                states=states,verifier_sha256=digest(here),
                absolute_table_source_sha256=digest(here.with_name('large_stoploss.py')))
    here.with_name('sharp_marked_large_receipt.json').write_text(json.dumps(report,indent=2)+'\n')
    print(report,flush=True)


if __name__=='__main__':
    verify()
