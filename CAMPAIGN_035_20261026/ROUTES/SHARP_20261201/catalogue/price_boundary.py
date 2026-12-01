"""One bounded minimax LP per published representative. Proof uses only verify_boundary.py."""
import json
from fractions import Fraction
from math import lcm
import warnings
import numpy as np
from scipy.optimize import linprog, OptimizeWarning
from scipy import sparse
import verify_boundary as v

def price(record):
    cuts = np.asarray(v.cuts(record))
    k = len(cuts)
    exterior = (np.asarray(v.CHARS[1:])<0).astype(int)
    payoff = (cuts[:,None,:]*np.asarray(v.CHARS)[None,:,:]) @ exterior.T
    mat = sparse.hstack([sparse.csr_matrix(payoff.reshape(-1,15)), -sparse.kron(sparse.eye(k), np.ones((16,1)))],format="csr")
    fixed = np.zeros((1,15+k))
    fixed[0,:15] = 1
    obj = np.r_[np.zeros(15),np.ones(k)]
    with warnings.catch_warnings():
        warnings.simplefilter("ignore",OptimizeWarning)
        sol = linprog(obj,A_ub=mat,b_ub=np.zeros(16*k),A_eq=fixed,b_eq=[1],bounds=[(0,None)]*15+[(None,None)]*k,method="highs-ds",options={"threads":1})
    assert sol.success, sol.message
    def rat(x):
        return Fraction(float(x)).limit_denominator(1000000)
    p = [rat(x) for x in sol.x[:15]]
    norm = lcm(*(r.denominator for r in p))
    d = [[(i,rat(w)) for i,w in enumerate(row) if w>1e-8] for row in (-sol.ineqlin.marginals).reshape(k,16)]
    den = lcm(*(r.denominator for row in d for _,r in row))
    c = dict(record=record,normals=[int(r*norm) for r in p],denominator=den,decoder=[[(i,int(r*den)) for i,r in row] for row in d])
    lo,hi = v.check(c)
    assert lo==hi,(lo,hi)
    c["value"] = str(hi)
    return c

if __name__=="__main__":
    rows=[]
    for i,old in enumerate(v.bank()):
        cert = price(old["record"])
        rows.append(cert)
        (v.HERE / "boundary_prices.json").write_text(json.dumps(rows,separators=(",",":"))+"\n")
        print(i,cert["value"],flush=True)
