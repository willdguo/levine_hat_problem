"""Four-high tilted bounds near the dense endpoint."""

from argparse import ArgumentParser
from fractions import Fraction as F
from pathlib import Path
import json

import numpy as np

from r24_anchor_verify import check_dual, discover, linear_group
from r24_flat_verify import SIMPLEX, lift, physical, span
import r25_signed_dense as signed


REGIMES = (
    (F(760,1000), F(768,1000), F(3,16), F(640,1000)),
    (F(765,1000), F(777,1000), F(7,32), F(6395,10000)),
    (F(775,1000), F(784,1000), F(15,64), F(6395,10000)),
    (F(782,1000), F(790,1000), F(1,4), F(6395,10000)),
    (F(790,1000), F(797,1000), F(17,64), F(6395,10000)),
    (F(795,1000), F(804,1000), F(9,32), F(6395,10000)),
    (F(804,1000), F(810,1000), F(19,64), F(6397,10000)),
)
SIGNED_REGIMES = (
    (F(3,16), F(76,100), F(81,100), F(638,1000)),
    (F(5,16), F(76,100), F(81,100), F(638,1000)),
)
SAVE = Path(__file__).with_name("r25_inverse_dense_four.json")


def check_ordinary(stored, generate):
    from r25_signed_dense_four_catalogue import four_high_orbits

    units = np.eye(15, dtype=np.int64)
    anchor = units[0]
    cons = list(units-anchor) + [-anchor, anchor]
    high_rhs = []
    for v in range(2, 16, 2):
        sign = -1 if v >= 8 else 1
        cons.append(sign * (anchor + units[v-1] + units[v]))
        high_rhs.append(2*sign)
    checked = discarded = total = old = new = 0
    for basis, kind in four_high_orbits():
        total += 1
        if kind == "new-signed":
            new += 1
            continue
        if kind == "old-signed":
            old += 1
            for lo,hi,t,cap in REGIMES:
                assert ((3-6*t)*(14*F(9,16)+hi)+6+60*t-6*lo)/48 <= cap
            continue
        assert kind == "ordinary"
        cuts = np.bitwise_xor.outer([lift(s) for s in span(basis)], SIMPLEX)
        rows = 1 - 2 * ((cuts[:, :, None] >> np.arange(15)) & 1)
        leader = F(int(rows.sum(axis=2).max(axis=1).sum()), len(rows))
        key = ",".join(map(str,basis))
        for i,(lo,hi,t,cap) in enumerate(REGIMES):
            if ((3-6*t)*leader + 6 + 60*t - 6*lo)/48 <= cap:
                discarded += 1
                continue
            rhs = [F(0)]*15 + [-lo,hi] + high_rhs
            obj = [3-6*t if v >= 8 else F(4) for v in range(1,16)]
            obj[0] = 12*t
            dictionary_key = f"{i}/{key}"
            if generate:
                z = discover(rows, cons, rhs, obj)
                if not check_dual(rows, cons, rhs, obj, 48*cap-24*t, z):
                    assert not physical(basis), (i,basis)
                    stored[dictionary_key] = "no cover"
                else:
                    stored[dictionary_key] = {j:str(x) for j,x in enumerate(z) if x}
            else:
                if stored[dictionary_key] == "no cover":
                    assert not physical(basis)
                else:
                    z = [F(0)] * len(rhs)
                    for j,x in stored[dictionary_key].items():
                        z[int(j)] = F(x)
                    assert check_dual(rows, cons, rhs, obj, 48*cap-24*t, z)
            checked += 1
    assert total == 902 and new == old == 2 and len(stored) == checked
    print(f"Verified {checked} ordinary dual or graph checks and {discarded}"
          f" leader bounds in {total} marked orbits.")


def check_signed(stored):
    group = linear_group()
    reps, orientations = signed.orientation_classes()
    for basis in signed.CASES:
        words = sorted(lift(k)^d for k in span(basis) for d in SIMPLEX)
        index = {w:i for i,w in enumerate(words)}
        tables = []
        for tilt,left,right,cap in SIGNED_REGIMES:
            key = ",".join(map(str,basis)) + "/" + str(tilt)
            tables.append((cap,signed.signed_supports(words,reps,tilt,left,right,stored[key])))
        count = 0
        for edges in signed.graph_representatives(basis,words,index,group):
            n = max(max(e) for e in edges)+1
            y = (np.arange(1 << (n-1))[:,None] >> (np.arange(n)-1).clip(min=0)) & 1
            y[:,0] = 0
            e = np.array(edges)
            cut = y[:,e[:,0]] ^ y[:,e[:,1]]
            ids = np.array([index[int(w)] for w in cut @ signed.BITS])
            gauges = orientations[((cut * y[:,e[:,0]]) @ signed.BITS)[:,None] ^ reps[None,:]]
            for cap, family in tables:
                passed = np.zeros(len(reps),dtype=bool)
                for table,den,offset in family:
                    lim = (48*cap-offset)*den*len(y)
                    total = table[ids[:,None],gauges].sum(axis=0,dtype=np.int64)
                    passed |= total <= lim.numerator // lim.denominator
                assert np.all(passed), (basis,cap,edges)
            count += 1
        print(f"Verified both signed tilt endpoints on {count} graph classes for {basis}.")
    for lo,hi,t,cap in REGIMES:
        assert all(l<=lo<=hi<=r and c<=cap for _,l,r,c in SIGNED_REGIMES)
        assert SIGNED_REGIMES[0][0] <= t <= SIGNED_REGIMES[1][0]


if __name__ == "__main__":
    parser = ArgumentParser()
    parser.add_argument("--generate-ordinary", action="store_true")
    args = parser.parse_args()
    data = json.loads(SAVE.read_text()) if SAVE.exists() else {}
    if args.generate_ordinary:
        data["ordinary"] = {}
    check_ordinary(data["ordinary"],args.generate_ordinary)
    if args.generate_ordinary:
        SAVE.write_text(json.dumps(data,separators=(",",":"))+"\n")
    else:
        check_signed(data["signed"])
