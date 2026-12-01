"""Locate the pinned signed-hyperplane caps and five maximum-line exceptions."""
from pathlib import Path
import gzip
import json
import numpy as np


def build():
    import r27_sparse_marked_line as marked
    import r28_flat_maximum_line as maximum
    import r29_maximum_line_hyperplanes as hyper
    _,idx,charts=marked.types_and_charts()
    physical=hyper.marked_flags(charts,idx)
    catalogue=json.loads((maximum.ROOT/'r25_signed_entry_certificates.json').read_bytes())
    saved=json.loads(gzip.decompress((maximum.ROOT/'r28_flat_maximum_line.json.gz').read_bytes()))
    exceptional=[]
    for i,trip in enumerate(maximum.marked_lines(catalogue)):
        rec=saved.get(str(i))
        if rec and isinstance(rec[0][0],list):exceptional.append(trip)
    assert i+1==15228 and len(exceptional)==5
    rotations=set()
    group=maximum.anchor.linear_group()
    for basis,a,plane in exceptional:
        for perm in maximum.anchor.stabilizer(group,basis):
            rotations.add((basis,int(perm[a]),sum(1<<int(perm[v]) for v in plane)))
    ids={}
    for j in range(3):
        special=[]
        for index in idx[j][17]:
            basis,a,pairs,high,inside=charts[j][index]
            mask=(1<<a)+sum(1<<v for i in inside for v in pairs[i])
            if (basis,int(a),mask) in rotations:special.append(int(index))
        ids[j]=np.asarray(special,dtype=int)
    return physical,ids
