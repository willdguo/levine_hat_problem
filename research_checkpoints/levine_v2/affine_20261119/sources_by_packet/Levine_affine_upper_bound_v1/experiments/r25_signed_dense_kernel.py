"""Four-high signed bounds with the outside mean clipped at 1/2 + M/4."""

import argparse
from fractions import Fraction as F
import json
from pathlib import Path

import numpy as np

from r24_anchor_verify import check_dual, linear_group
from r24_flat_verify import lift, physical, SIMPLEX, span
from r25_signed_dense import (BITS, CASES, graph_representatives, orientation_classes,
                              signed_supports)
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_upper import inequalities


ROOT = Path(__file__).resolve().parent
ORDINARY = ROOT / 'r25_signed_dense_kernel_ordinary.json'
SIGNED = ROOT / 'r25_signed_dense_kernel_orientations.json'
REGIMES = [(F(a,1000),F(b,1000),F(c,10000)) for a,b,c in
           [(716,740,6250),(740,757,6270),(757,771,6287),(771,786,6311),
            (786,810,6334),(810,835,6331),(835,875,6321),(875,910,6303),
            (910,930,6290)]]


def discover_clipped(rows,lo,hi):
    from scipy.optimize import linprog
    from scipy.sparse import csr_matrix, eye, hstack, kron
    normals,rhs,_ = inequalities(lo,hi,F(0))
    z = rows.reshape(-1,15)
    kernel = np.asarray([0]+[4]*6+[0]*8)
    outer = np.asarray([0]*7+[1/8]*8)
    # The auxiliary scalar x satisfies x <= C and x <= 1/2 + M/4.
    # Maximizing 24H + 24x gives 48 times the clipped score.
    constraints = np.column_stack([np.vstack([(z@np.asarray(normals).T).T,-z@outer,-z[:,0]/4]),
                                   [0]*len(rhs)+[1,1]])
    n = len(rows)
    eq = hstack([kron(eye(n),np.ones((1,16))),csr_matrix((n,1))])
    cost = np.r_[-z@kernel,-24]
    res = linprog(cost,A_eq=eq,b_eq=np.ones(n)/n,A_ub=constraints,
                  b_ub=np.asarray([*rhs,0,.5],float),bounds=[(0,None)]*len(z)+[(None,None)])
    if not res.success:
        # The ordinary fixed-tilt discovery routine handles infeasibility by a slack.
        from r24_anchor_verify import discover
        t = F(0)
        _,_,obj = inequalities(lo,hi,t)
        return t, discover(rows,normals,rhs,obj)
    dual = [F(max(0,-float(x))).limit_denominator(100000) for x in res.ineqlin.marginals]
    assert dual[-2]+dual[-1] == 24
    return dual[-1]/48,dual[:-2]


def ordinary(generate=False):
    cert = {} if generate else json.loads(ORDINARY.read_text())
    checked = 0
    for basis,kind in four_high_orbits():
        if kind == 'new-signed':
            continue
        members = span(basis)
        words = np.bitwise_xor.outer([lift(s) for s in members],SIMPLEX)
        rows = 1-2*((words[:,:,None] >> np.arange(15)) & 1)
        leader = F(int(rows.sum(axis=2).max(axis=1).sum()),len(rows))
        for j,(lo,hi,bound) in enumerate(REGIMES):
            raw = F(14*9,16)+hi if kind == 'old-signed' else leader
            if min(((3-6*t)*raw+6+60*t-6*lo)/48 for t in (F(0),F(1,2))) <= bound:
                continue
            assert kind == 'ordinary'
            key = str(j)+'/'+','.join(map(str,basis))
            if generate:
                tilt,z = discover_clipped(rows,lo,hi)
                normal,rhs,obj = inequalities(lo,hi,tilt)
                if check_dual(rows,normal,rhs,obj,48*bound-24*tilt,z):
                    cert[key] = [str(tilt), {i:str(v) for i,v in enumerate(z) if v}]
                else:
                    assert not physical(basis),(key,lo,hi,bound)
                    cert[key] = 'no-cover'
            record = cert[key]
            if record == 'no-cover':
                assert not physical(basis)
            else:
                tilt = F(record[0]); assert 0 <= tilt <= F(1,2)
                normal,rhs,obj = inequalities(lo,hi,tilt)
                z = [F(record[1].get(str(i),record[1].get(i,0))) for i in range(len(rhs))]
                assert check_dual(rows,normal,rhs,obj,48*bound-24*tilt,z),key
            checked += 1
    assert checked == len(cert)
    if generate:
        ORDINARY.write_text(json.dumps(cert,separators=(',',':'))+'\n')
    print(f'Checked {checked} clipped ordinary four-high certificates.')


def physical_restrictions(basis,word_list,representatives,orientations,group, **mark):
    word_index = {w:i for i,w in enumerate(word_list)}
    for edges in graph_representatives(basis,word_list,word_index,group,**mark):
        n = max(max(e) for e in edges)+1
        y = (np.arange(1 << (n-1))[:,None] >> (np.arange(n)-1).clip(min=0)) & 1
        y[:,0] = 0
        e = np.asarray(edges)
        cut = y[:,e[:,0]] ^ y[:,e[:,1]]
        ids = np.asarray([word_index[int(w)] for w in cut@BITS],dtype=np.int16)
        initial = (cut*y[:,e[:,0]])@BITS
        gauge = orientations[initial[:,None]^representatives[None,:]].astype(np.int16)
        yield ids,gauge


def signed():
    cert = json.loads(SIGNED.read_text())
    group = linear_group()
    reps, orientations = orientation_classes()
    for basis,(_,count) in CASES.items():
        key = ','.join(map(str,basis))
        words = sorted(lift(s)^w for s in span(basis) for w in SIMPLEX)
        charts = list(physical_restrictions(basis,words,reps,orientations,group))
        assert len(charts) == count
        for j,(lo,hi,bound) in enumerate(REGIMES):
            passed = np.zeros((count,len(reps)),dtype=bool)
            for text,duals in cert[key][str(j)].items():
                t = F(text); assert 0 <= t <= F(1,2)
                for table,den,offset in signed_supports(words,reps,t,lo,hi,duals):
                    for i,(ids,gauge) in enumerate(charts):
                        limit = (48*bound-offset)*den*len(ids)
                        passed[i] |= table[ids[:,None],gauge].sum(0,dtype=np.int64) <= limit.numerator//limit.denominator
            assert passed.all(),(basis,lo,hi,np.argwhere(~passed)[:1])
        print(f'Checked every clipped tilt cover on {count} signed graph classes for {basis}.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate-ordinary',action='store_true')
    args = parser.parse_args()
    ordinary(args.generate_ordinary)
    signed()
