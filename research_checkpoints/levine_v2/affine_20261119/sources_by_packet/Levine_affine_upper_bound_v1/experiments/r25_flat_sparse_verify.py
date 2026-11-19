"""Affine rank-four score bounds and exact moments for a sparse sum-free high set."""
from fractions import Fraction as F
from itertools import combinations
from math import comb, lcm
import json

import numpy as np

import r24_anchor_verify as anchor
from r24_cap_moments import BASE, DIRECTION


# The components of each local bound are intercept and slope in M.
B2 = (F(9, 14), F(0))
B3 = (
    (F(71,100), F(3,4), (F(15,28), F(1,6))),
    (F(3,4), F(4,5), (F(5,7), F(-1,14))),
    (F(4,5), F(21,25), (F(23,35), F(0))),
    (F(21,25), F(9,10), (F(5,14), F(5,14))),
)
B4 = (
    (F(71,100), F(23,32), (F(39,56), F(-1,14))),
    (F(23,32), F(9,10), (F(2,7), F(1,2))),
)
PIECES = {2: ((F(71,100), F(9,10), B2),), 3: B3, 4: B4}


def at(line, x):
    return line[0] + line[1] * x


def dominated(lines, bound, left, right):
    # Violation is an intersection of open half-lines. Equivalently,
    # the maximum of the lower envelope relative to an affine target
    # occurs at an endpoint or at a crossing of two of the given lines.
    if any(max(at(line, left)-at(bound, left),
               at(line, right)-at(bound, right)) <= 0 for line in lines):
        return True
    points = {left, right}
    for (a,b),(c,d) in combinations(lines, 2):
        if b != d:
            x = (c-a)/(b-d)
            if left < x < right:
                points.add(x)
    return all(min(at(line, x) for line in lines) <= at(bound, x) for x in points)


def affine_certificates(basis, flags, stored, pieces=PIECES, extra_duals=None):
    words = np.bitwise_xor.outer([anchor.lift(s) for s in anchor.span(basis)],
                                 anchor.SIMPLEX)
    rows = 1 - 2*((words[:,:,None] >> np.arange(15)) & 1)
    leader = F(int(rows.sum(axis=2).max(axis=1).sum()), len(rows))
    units = np.eye(15, dtype=np.int64)
    for a, pairs, chosen in flags:
        size = len(chosen)
        anc = units[a-1]
        cons = [u-anc for u in units] + [-anc, anc]
        signs = []
        for i,(b,c) in enumerate(pairs):
            factor = -1 if i in chosen else 1
            cons.append(factor*(units[b-1]+units[c-1]+anc))
            signs.append(2*factor)
        cons = np.array(cons, dtype=np.int64)
        lines = {(leader/14, F(-1,14))}
        pair_cap = (1-F(size,7), F(3*size,14)-F(1,2))
        # d+(size/7)(M-d) is the elementary low/high pair cap.
        lines.add(pair_cap)
        saved_slope = 7 if size == 4 else 0
        obj = np.ones(15, dtype=np.int64)
        obj[a-1] = -saved_slope
        for regime in range(3+int(bool(extra_duals))):
            source = extra_duals if regime==3 else stored
            key = '/'.join((','.join(map(str,basis)), str(a),
                            ','.join(map(str,chosen)), str(regime)))
            if key not in source:
                continue
            weights = [F(0)]*len(cons)
            for i, z in source[key].items():
                weights[int(i)] = F(z)
            assert min(weights) >= 0
            den = lcm(*(z.denominator for z in weights))
            z = np.asarray([int(den*t) for t in weights], dtype=np.int64)
            assert np.abs(z).sum().item() < 2**50
            coeff = den*obj - z@cons
            assert sum(abs(int(v)) for v in coeff)*len(rows) < 2**62
            maximum = (rows@coeff).max(axis=1).sum()
            intercept = F(int(maximum), den*len(rows))
            intercept += sum(z*b for z,b in zip(weights[17:], signs))
            slope = weights[16]-weights[15]+saved_slope
            lines.add((intercept/14, slope/14))
        for left, right, bound in pieces[size]:
            assert dominated(lines, bound, left, right), (basis,a,chosen,left,right)
        yield 1


def singleton_flags(basis, group):
    stabilizer = anchor.stabilizer(group, basis)
    lifts = [anchor.lift(z) for z in basis]
    seen = set()
    for a in range(1,16):
        pairs = [(i,i^a) for i in range(1,16) if i < (i^a)]
        for j,(b,c) in enumerate(pairs):
            pts = [a,b,c]
            line = sum(1 << (z-1) for z in pts)
            if (a,line) in seen or any((s&line).bit_count()%2 for s in lifts):
                continue
            images = (1 << (stabilizer[:,pts].astype(np.int32)-1)).sum(axis=1)
            seen.update(zip(stabilizer[:,a], images))
            yield a,pairs,j


def verify_singletons(basis, group, certs, lo=F(71,100), hi=F(9,10), cap=F(127,200)):
    words = np.bitwise_xor.outer([anchor.lift(s) for s in anchor.span(basis)],
                                 anchor.SIMPLEX)
    rows = 1-2*((words[:,:,None] >> np.arange(15)) & 1)
    units = np.eye(15,dtype=np.int64)
    for a,pairs,chosen in singleton_flags(basis,group):
        anc = units[a-1]
        constraints = [u-anc for u in units] + [-anc, anc]
        rhs = [F(0)]*15 + [-lo,hi]
        for i,(b,c) in enumerate(pairs):
            sign = -1 if i == chosen else 1
            constraints.append(sign*(units[b-1]+units[c-1]+anc))
            rhs.append(2*sign)
        obj = [F(1)]*15
        obj[a-1] = F(0)
        key = '/'.join((','.join(map(str,basis)),str(a),str(chosen)))
        weights = [F(0)]*len(constraints)
        for i,t in certs[key].items():
            weights[int(i)] = F(t)
        assert anchor.check_dual(rows,constraints,rhs,obj,14*cap,weights)
        yield 1


def certify_local():
    group = anchor.linear_group()
    root = anchor.ROOT
    stored = json.loads((root/'r24_anchor_certificates.json').read_text())
    # r24_flat_verify verifies the exact exhaustive list of candidate spaces.
    universe = json.loads((root/'r24_flat_certificates.json').read_text())
    singles = json.loads((root/'r25_flat_sparse_singles.json').read_text())
    count = singleton_count = 0
    for key, kind in universe.items():
        basis = tuple(map(int,key.split(',')))
        if kind == 'signed':
            assert basis in ((93,), (1,92))
            continue
        if not anchor.physical(basis):
            continue
        singleton_count += sum(verify_singletons(basis,group,singles))
        count += sum(affine_certificates(basis, anchor.flags(basis,group), stored))
    assert count == 1741 and singleton_count == len(singles) == 1110
    assert (15*F(16,25)-F(71,100))/14 == F(127,200)
    assert F(9,16) <= F(127,200)
    for pieces in PIECES.values():
        for left,right,bound in pieces:
            # Noncandidate raw syndromes, then the two omitted signed exceptions.
            assert dominated([(F(48,70),F(-1,14))], bound, left, right)
            assert dominated([(F(9,16),F(0))], bound, left, right)
    print('Checked',count,'ordinary flags and',singleton_count,'single-high flags.')


def bernstein(poly, left, right):
    degree = len(poly)-1
    shifted = [sum(poly[j]*comb(j,i)*left**(j-i)
                   for j in range(i,degree+1))*(right-left)**i
               for i in range(degree+1)]
    return max(sum(shifted[i]*F(comb(k,i),comb(degree,i)) for i in range(k+1))
               for k in range(degree+1))


def check_moments(m, scores, target, subdivisions=64):
    slope = sum(q*z for q,z in zip(scores,DIRECTION))
    base = [sum(q*p[i] for q,p in zip(scores,BASE)) for i in range(4)]
    base[0] -= target
    # Each polynomial bounds S-target, possibly times positive 1-w.
    polynomials = []
    for p, z in zip(BASE,DIRECTION):
        if slope*z <= 0:
            polynomials.append([a-slope*b/z for a,b in zip(base,p)])
    if slope < 0:
        # t >= 7*w^4/(1-w) from Fourier, Parseval and sum-freeness.
        polynomials.append([base[0],base[1]-base[0],base[2]-base[1],
                            base[3]-base[2],7*slope-base[3]])
    if slope > 0:
        # Four high points require, in particular, three independent high points.
        polynomials.append([*base[:3],base[3]+7*slope])
    for i in range(subdivisions):
        left,right=(F(5*j,16*subdivisions) for j in (i,i+1))
        assert min(bernstein(p,left,right) for p in polynomials) <= 0, (m,left,right)


def certify_moments():
    target = F(13299,20480)
    for l3,r3,c3 in B3:
        for l4,r4,c4 in B4:
            for l1,r1,c1 in ((F(71,100),F(311,400),(F(127,200),F(0))),
                             (F(311,400),F(9,10),(F(6,7),F(-2,7)))):
                left,right = max(l1,l3,l4),min(r1,r3,r4)
                if left > right:
                    continue
                for m in (left,right):
                    scores = (1-m/2,at(c1,m),at(B2,m),at(c3,m),at(c4,m))
                    check_moments(m,scores,target)
    print('Certified S <=',target,'for 71/100 <= M <= 9/10 and w <= 5/16.')


if __name__=='__main__':
    certify_local()
    certify_moments()
