"""Check the anchored seven-pair score when none of the pairs is high."""
from fractions import Fraction as F
from pathlib import Path
import gzip
import json
import numpy as np
from r24_anchor_verify import ROOT, SIMPLEX, linear_group, stabilizer, span, lift, physical
from r24_anchor_verify import check_dual

LOW,HIGH,CAP=F(179,250),F(37,50),F(157,250)
SAVE=Path(__file__).with_name("r26_flat_zero_certificates.json.gz")


def verify():
    catalogue=json.loads((ROOT/"r25_signed_entry_certificates.json").read_text())
    with gzip.open(SAVE,"rt") as file:
        cert=json.load(file)
    group=linear_group()
    units=np.eye(15,dtype=np.int64)
    seen=set()
    # Beyond the 14/5 leader cutoff the total 15-position raw bound is 47/5.
    assert (F(47,5)-LOW)/14 < CAP and F(9,16)<CAP
    for label,kind in catalogue.items():
        if kind=="signed" or kind=="no-cover":
            continue
        basis=tuple(map(int,label.split(",")))
        if label in cert:
            assert cert[label]=="no-cover" and not physical(basis)
            seen.add(label)
            continue
        words=np.bitwise_xor.outer([lift(x) for x in span(basis)],SIMPLEX)
        rows=1-2*((words[:,:,None]>>np.arange(15))&1)
        n=len(rows)
        lead=F(int(rows.sum(axis=2).max(axis=1).sum()),n)
        if lead-LOW<=14*CAP:
            continue
        st=stabilizer(group,basis)
        used=set()
        for a in range(1,16):
            if a in used:
                continue
            used.update(st[:,a])
            key=f"{label}/{a}"
            seen.add(key)
            anc=units[a-1]
            pairs=[(i,i^a) for i in range(1,16) if i<(i^a)]
            c=np.array([*list(units-anc),-anc,anc,
                        *[units[i-1]+units[j-1]+anc for i,j in pairs]])
            rhs=[F(0)]*15+[-LOW,HIGH]+[F(2)]*7
            objective=[F(int(i!=a-1)) for i in range(15)]
            weights=[F(0)]*len(rhs)
            for k,v in cert[key].items():
                weights[int(k)]=F(v)
            assert check_dual(rows,c,rhs,objective,14*CAP,weights),(key,weights)
    assert seen==set(cert) and len(seen)==1302
    return len(seen)-4


if __name__=="__main__":
    print(f"Checked {verify()} anchored duals and four nonphysical spaces; zero-high mean <= {CAP}.")
