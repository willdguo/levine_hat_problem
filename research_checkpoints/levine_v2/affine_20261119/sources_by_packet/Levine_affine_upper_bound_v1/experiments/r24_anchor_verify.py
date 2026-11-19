"""Prove the upper scores for an anchored four-dimensional restriction.

The default replay uses stored rational multipliers and integer Walsh
maximization. Pass --generate to rediscover the certificate with HiGHS.
"""

from fractions import Fraction as F
from itertools import combinations
from math import lcm
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import json
import subprocess

import numpy as np

from r24_flat_verify import COORDINATES, SIMPLEX, lift, physical, span


ROOT = Path(__file__).resolve().parent
REGIMES = (
    (F(93,128), F(3,4), F(37,56)),
    (F(3,4), F(4,5), F(133,200)),
    (F(4,5), F(7,8), F(84,125)),
)


def linear_group():
    maps = []
    for a in range(1, 16):
        for b in range(1, 16):
            if b == a:
                continue
            line = {0, a, b, a^b}
            for c in range(1, 16):
                if c in line:
                    continue
                plane = line | {x^c for x in line}
                for d in range(1, 16):
                    if d not in plane:
                        maps.append(span((a,b,c,d)))
    assert len(maps) == 20160
    return np.array(maps, dtype=np.int16)


def stabilizer(group, basis):
    space = set(span(basis))
    candidates = group
    for syndrome in basis:
        word = lift(syndrome)
        image = np.zeros(len(candidates), dtype=np.int32)
        for i in range(1, 16):
            if word & (1 << (i-1)):
                image |= 1 << (candidates[:,i].astype(np.int32)-1)
        row = sum((((image >> (i-1)) & 1)*i) for i in (1,2,4,8))
        rem = image ^ np.asarray(SIMPLEX, dtype=np.int32)[row]
        code = sum((((rem >> (i-1)) & 1) << j) for j,i in enumerate(COORDINATES))
        candidates = candidates[np.isin(code, tuple(space))]
    return candidates


def flags(basis, group):
    stabilizes = stabilizer(group, basis)
    lifts = [lift(x) for x in basis]
    seen = set()
    for a in range(1,16):
        pairs = [(i,i^a) for i in range(1,16) if i < (i^a)]
        matched = [i for i,(b,c) in enumerate(pairs)
                   if all((v & ((1<<(a-1)) | (1<<(b-1)) | (1<<(c-1)))).bit_count()%2 == 0
                          for v in lifts)]
        for size in (2,3,4):
            for chosen in combinations(matched, size):
                if any(pairs[i][0]^pairs[j][0]^pairs[k][0] in (0,a)
                       for i,j,k in combinations(chosen,3)):
                    continue
                pts = tuple(v for i in chosen for v in pairs[i])
                mask = sum(1<<(v-1) for v in pts)
                if (a,mask) in seen:
                    continue
                image = np.sum(1 << (stabilizes[:,pts].astype(np.int32)-1), axis=1)
                seen.update(zip(stabilizes[:,a], image))
                yield a, pairs, chosen


def check_dual(rows, constraints, rhs, obj, bound, multipliers):
    """Check objective <= bound. rows lists the admissible signs in each syndrome coset."""
    den = lcm(*(x.denominator for x in multipliers),*(x.denominator for x in obj))
    weights = [int(x*den) for x in obj]
    for z, cons in zip(multipliers, constraints):
        assert z >= 0
        coeff = int(z*den)
        for j, entry in enumerate(cons):
            weights[j] -= coeff*entry
    # rows has dtype int64. This bound also protects the final NumPy sum.
    assert sum(abs(z) for z in weights)*len(rows) < 2**62
    vals = rows @ np.asarray(weights, dtype=np.int64)
    total = F(int(vals.max(axis=1).sum()), den*len(rows))
    return total + sum(z*b for z,b in zip(multipliers,rhs)) <= bound


def discover(rows, constraints, rhs, obj):
    from scipy.optimize import linprog
    from scipy.sparse import csr_matrix, eye, hstack, kron

    n = len(rows)
    samples = rows.reshape(-1, 15)
    eq = kron(eye(n), np.ones((1, 16)), format='csr')
    matrix = (samples @ np.asarray(constraints, dtype=np.int64).T).T
    objective = -(samples @ np.asarray(obj, dtype=float))
    params = dict(b_eq=np.ones(n)/n, b_ub=np.asarray(rhs, dtype=float),
                  bounds=(0, None), method='highs')
    res = linprog(objective, A_eq=eq, A_ub=matrix, **params)
    if not res.success:
        # A penalized slack permits dual discovery even for infeasible flags.
        relaxed = hstack([csr_matrix(matrix), -np.ones((len(rhs), 1))])
        res = linprog(np.r_[objective, 10000.], A_ub=relaxed,
                      A_eq=hstack([eq, csr_matrix((n, 1))]), **params)
    if not res.success:
        raise RuntimeError('Could not discover a dual certificate')
    return [F(max(0., -float(z))).limit_denominator(100000)
            for z in res.ineqlin.marginals]


def verify(basis, flags_for_basis, certificates, generate):
    syndromes = [lift(x) for x in span(basis)]
    n = len(syndromes)
    words = np.bitwise_xor.outer(syndromes, SIMPLEX)
    rows = 1-2*((words[:,:,None] >> np.arange(15)) & 1)
    leader_bound = F(sum(max(row.sum(axis=1)) for row in rows), n)
    units = np.eye(15,dtype=np.int64)
    used = solves = 0
    for a,pairs,chosen in flags_for_basis:
        anchor = units[a-1]
        high = set(chosen)
        size = len(high)
        constraints = [tuple(map(int, unit-anchor)) for unit in units]
        constraints.extend([tuple(map(int, -anchor)),tuple(map(int, anchor))])
        extra_rhs = []
        for i,(b,c) in enumerate(pairs):
            v = units[b-1] + units[c-1] + anchor
            constraints.append(tuple(map(int, -v if i in high else v)))
            extra_rhs.append(F(-2 if i in high else 2))
        for regime, (ml,mh,k3) in enumerate(REGIMES):
            # Objective: sum of 14 scores <= 14*intercept + slope*M.
            intercept, slope = ((F(9,14),0) if size==2 else
                                (k3,0) if size==3 else (F(2,7),7))
            obj = [F(1)]*15
            obj[a-1] = F(-slope)
            bound = 14*intercept
            used += 1
            if leader_bound-(1+slope)*ml <= bound:
                continue
            rhs = [F(0)]*15 + [-ml,mh] + extra_rhs
            key = '/'.join((','.join(map(str,basis)), str(a),
                            ','.join(map(str,chosen)), str(regime)))
            if generate:
                weights = discover(rows, constraints, rhs, obj)
                certificates[key] = {i: str(z) for i,z in enumerate(weights) if z}
            else:
                weights = [F(0)]*len(rhs)
                for index, value in certificates[key].items():
                    weights[int(index)] = F(value)
            solves += 1
            if not check_dual(rows, constraints, rhs, obj, bound, weights):
                raise AssertionError((key, 'failed rational certificate', bound))
    return used, solves


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate', action='store_true',
                        help='rediscover, check, and save the rational multipliers')
    generate = parser.parse_args().generate
    path = ROOT/'r24_anchor_certificates.json'
    certificates = {} if generate else json.loads(path.read_text())
    group = linear_group()
    cert = json.loads((ROOT/'r24_flat_certificates.json').read_text())
    with TemporaryDirectory() as temp:
        binary = Path(temp)/'orbits'
        subprocess.run(['c++','-O3','-std=c++17',str(ROOT/'r24_flat_rank4.cpp'),
                        '-o',str(binary)],check=True)
        raw = subprocess.run([str(binary)],capture_output=True,text=True,check=True)
    used = solves = 0
    seen = set()
    for line in raw.stdout.splitlines():
        rank,cost,*basis = map(int,line.split())
        assert rank==len(basis)
        key = ','.join(map(str,basis))
        seen.add(key)
        if cert[key]=='signed':
            assert tuple(basis) in ((93,), (1,92))
            continue
        if not physical(basis):
            continue
        tests, lps = verify(basis, flags(basis,group), certificates, generate)
        used += tests
        solves += lps
    assert seen == set(cert)
    assert (used, solves) == (5223, 4045)
    assert len(certificates) == solves
    if generate:
        path.write_text('{\n' + ',\n'.join(
            json.dumps(key) + ':' + json.dumps(value, separators=(',', ':'))
            for key,value in certificates.items()) + '\n}\n')
    print(f'Certified {used} flag and parameter cases, including {solves} rational LP certificates.')


if __name__=='__main__':
    main()
