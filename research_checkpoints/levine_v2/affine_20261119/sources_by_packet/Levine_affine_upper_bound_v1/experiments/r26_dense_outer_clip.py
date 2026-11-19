"""Local support bounds after fixing the kernel chart and penalizing low exterior deficits."""

from fractions import Fraction as F
from functools import lru_cache
from math import lcm
from pathlib import Path
import argparse
import json

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import lift, physical, SIMPLEX, span
from r25_flat_tilt_verify import all_flags
from r25_signed_dense_kernel import REGIMES as FOUR_HIGH


ROOT = Path(__file__).resolve().parent
STORE = ROOT / 'r26_dense_outer_clip_ordinary.json'
SIGNED = ROOT / 'r26_dense_outer_clip_signed.json'
START, END = F(716,1000), F(93,100)
SIGNED_CAP = F(6303,10000)
WEIGHTS = (F(1,4),)
SCALE = 1 << 23
DISCOVERY = tuple(F(i,1000) for i in (716,735,750,765,780,795,800,815,833,850,875,900,930))


def tilted_line(rows, normals, rhs, anchor, kernel_weights, exterior_weights,
                low_count, lam, z, theta):
    assert F(0) <= theta <= F(1,2) and len(z) == len(rhs) and min(z) >= 0
    eta, zeta = 24-48*theta, 48*theta
    w = [24*F(h)+eta*F(c) for h,c in zip(kernel_weights,exterior_weights)]
    w[anchor-1] += eta*lam*low_count/2 + zeta/4
    const = -eta*lam*low_count + zeta/2
    den = lcm(*(v.denominator for v in w+z))
    vec = np.array([int(v*den) for v in w],dtype=np.int64)
    vec -= np.array([int(v*den) for v in z],dtype=np.int64) @ normals
    assert sum(abs(int(x)) for x in vec)*len(rows) < 2**61
    support = F(int((rows@vec).max(axis=1).sum()),den*len(rows))
    return (support+const+sum(v*b for v,b in zip(z,rhs)))/48,(z[16]-z[15])/48


def discover(rows,normals,rhs,anchor,hweights,cweights,k,lam,M):
    from scipy.optimize import linprog
    from scipy.sparse import csr_matrix,eye,hstack,kron
    z = rows.reshape(-1,15)
    low = 4-k
    unit = np.eye(15)[anchor-1]
    adjusted = np.asarray(cweights,float) + float(lam)*low*unit/2
    A = np.column_stack([np.vstack([(z@normals.T).T, -z@adjusted, -z@unit/4]),
                         [0]*len(rhs)+[1,1]])
    b = np.asarray([*rhs,-lam*low,F(1,2)],float)
    b[15:17] = [-float(M),float(M)]
    n = len(rows)
    E = hstack([kron(eye(n),np.ones((1,16))),csr_matrix((n,1))])
    cost = np.r_[-24*(z@np.asarray(hweights,float)),-24]
    res = linprog(cost,A_eq=E,b_eq=np.ones(n)/n,A_ub=A,b_ub=b,
                  bounds=[(0,None)]*len(z)+[(None,None)])
    if not res.success:
        # A slack on the known parity inequalities likewise provides valid duals.
        A = np.column_stack([A,-np.r_[np.ones(len(rhs)),0,0]])
        res = linprog(np.r_[cost,10000],A_eq=hstack([E,csr_matrix((n,1))]),
                      b_eq=np.ones(n)/n,A_ub=A,b_ub=b,
                      bounds=[(0,None)]*len(z)+[(None,None),(0,None)])
    assert res.success
    dual = [F(max(0,-float(v))).limit_denominator(100000) for v in res.ineqlin.marginals]
    assert dual[-1]+dual[-2] == 24
    return dual[:-2],dual[-1]/48


def build(generate=False):
    catalogue = json.loads((ROOT / 'r24_flat_certificates.json').read_text())
    signed_marks = set(json.loads(SIGNED.read_text()))
    stored = {} if generate else json.loads(STORE.read_text())
    group = linear_group(); units = np.eye(15,dtype=np.int64)
    profiles = {lam:[] for lam in WEIGHTS}
    used = set(); counts = [0]*4
    for key,kind in catalogue.items():
        if kind in ('signed','no-cover'):
            continue
        basis = tuple(map(int,key.split(',')))
        if not physical(basis):
            continue
        words = np.bitwise_xor.outer([lift(s) for s in span(basis)],SIMPLEX)
        rows = 1-2*((words[:,:,None] >> np.arange(15)) & 1)
        leader = F(int(rows.sum(axis=2).max(axis=1).sum()),len(rows))
        raw = ((leader+2)/16, -F(1,8))
        for a,pairs,selected in all_flags(basis,group):
            k = len(selected)
            if k not in (1,2,3):
                continue
            high = set(selected)
            anc = units[a-1]
            normals = [*list(units-anc),-anc,anc]; rhs = [F(0)]*17
            for j,(v,b) in enumerate(pairs):
                sign = -1 if j in high else 1
                normals.append(sign*(anc+units[v-1]+units[b-1]));rhs.append(F(2*sign))
            normals = np.asarray(normals)
            for h in range(1,16):
                if (h&a).bit_count()%2 or any(not ((h & pairs[j][0]).bit_count()%2) for j in high):
                    continue
                counts[k] += 1
                mark = '/'.join((key,str(a),str(h)))
                if mark in signed_marks:
                    continue
                hk = [F(1,6) if v!=a and (h&v).bit_count()%2==0 else F(0) for v in range(1,16)]
                for lam in WEIGHTS:
                    cw = [F(0)]*15
                    for j,(v,b) in enumerate(pairs):
                        if (h&v).bit_count()%2:
                            cw[v-1] = cw[b-1] = F(1,8)+(lam/2 if j not in high else 0)
                    label = '/'.join((str(lam),mark,','.join(map(str,selected))))
                    lines = [raw,(1-F(k,8),-F(1,2)+F(3*k,16)),(F(3,4),-F(1,8))]
                    def unpack(record):
                        theta=F(record[0]); z=[F(record[1].get(str(i),0)) for i in range(24)]
                        return tilted_line(rows,normals,rhs,a,hk,cw,4-k,lam,z,theta)
                    if generate:
                        cert = []
                        for M in DISCOVERY:
                            if min(c+s*M for c,s in lines) <= F(627,1000):
                                continue
                            z,theta = discover(rows,normals,rhs,a,hk,cw,k,lam,M)
                            record = [str(theta), {str(i):str(x) for i,x in enumerate(z) if x}]
                            if record not in cert:
                                cert.append(record); lines.append(unpack(record))
                        if cert:
                            stored[label]=cert
                    elif label in stored:
                        lines.extend(unpack(r) for r in stored[label])
                    if label in stored:
                        used.add(label)
                    profiles[lam].append(lines)
    assert used == set(stored)
    result = {}
    for lam,flags in profiles.items():
        n = max(map(len,flags));arr = np.full((len(flags),n,2),[2*SCALE,0],dtype=np.int64)
        for i,lines in enumerate(flags):
            arr[i,:len(lines)] = [[-((-v*SCALE)//1) for v in line] for line in lines]
        result[lam] = arr
    if generate:
        STORE.write_text(json.dumps(stored,separators=(',',':'))+'\n')
    print('Checked clipped outer profiles by high count',counts[1:],flush=True)
    return result


@lru_cache(None)
def profiles():
    return build(False)


def bounds(data,m,n,p,q):
    if m<START or n>END:
        return []
    # The four-high, old signed and raw charts are covered separately. For zero
    # highs both signed component means are at most 1-M/2.
    four = max(v for a,b,v in FOUR_HIGH if a <= n and m <= b)
    raw = (F(19,2)+2-2*m)/16
    common = max(SIGNED_CAP, four, raw, 1-m/2)
    den = lcm(m.denominator,n.denominator)
    l,r = int(den*m),int(den*n)
    out = []
    for lam,arr in data.items():
        assert int(np.abs(arr).max())*den*3 < 2**62
        vals = den*arr[...,0] + np.maximum(l*arr[...,1],r*arr[...,1])
        value = F(int(vals.min(axis=1).max()),den*SCALE)
        out.append((lam,max(common,value)))
    return out


if __name__ == '__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate',action='store_true')
    args=parser.parse_args();data=build(args.generate)
    for i in range(74,93):
        print(i, bounds(data,F(i,100),F(i+1,100),F(1,2),F(1)))
