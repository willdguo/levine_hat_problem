"""Lift the pinned intrinsic pair-graph rows through the unchanged 5+11 columns."""
from fractions import Fraction as F
from math import comb
import numpy as np


def layout(mode, intervals):
    if mode not in (40, 41):
        raise ValueError("The central Fano adapter is for native levels 40 and 41")
    if (getattr(intervals, "superhigh", None) != mode or
            not getattr(intervals, "component_charge", False) or
            getattr(intervals, "pair_graphs", None) != 30):
        raise ValueError("Native level does not have the pinned graph/component/superhigh layout")
    return intervals.pair_graphs, 5 + 11


def normalization_rows(prefix, graph_mode, m):
    from r27_pair_graph_catalogue import SHAPES, features
    from r27_pair_graph_moments import integer_row
    if graph_mode not in (30, 31):
        raise ValueError("Expected the charged graph layout")
    tag = prefix - 10 - 1
    first_shape = tag - len(SHAPES)
    assert first_shape > 20
    rows = []
    for k in (2,3,4):
        entries = [(first_shape+i,features(*shape)) for i,shape in enumerate(SHAPES) if shape[0]==k]
        assert entries and all(f[0]+len(f[4])==comb(k,2) for _,f in entries)
        mass = {k:-1, **{col:1 for col,_ in entries}}
        rows.extend((integer_row(prefix,mass),integer_row(prefix,{c:-v for c,v in mass.items()})))
        rows.append(integer_row(prefix,{tag+5+k:2,15+k:-1}))
        missing = {col:len(f[4])*(m-F(1,2)) for col,f in entries}
        missing[tag+2*(k-2)] = -60
        missing[tag+2*(k-2)+1] = -30
        rows.append(integer_row(prefix,missing))
    return np.asarray(rows)


def augment(system, a, m, mode, intervals):
    """Keep the full native blocks and append only validated, zero-padded rows."""
    import graph_rows
    graph_mode, tail = layout(mode, intervals)
    blocks = system[2]
    width = blocks[0].shape[1]
    if any(B.shape[1]!=width for B in blocks):
        raise ValueError("Local native widths differ")
    prefix = width - tail
    checks = normalization_rows(prefix, graph_mode, m)
    padded = np.pad(checks, ((0,0),(0,tail)))
    # Compare the full original vectors, so a spurious prefix with nonzero
    # component/superhigh coefficients cannot pass a normalization check.
    required = {row.tobytes() for row in padded}
    for block in blocks:
        present = {row.tobytes() for row in block}
        if not required <= present:
            raise ValueError("Missing original graph normalization in a full native group")
    # The intrinsic builder uses only the geometry and the above rows to produce
    # its appended rows. This stub never enters a solver or certificate.
    stub = (system[0],system[1],[checks],*system[3:])
    intrinsic = graph_rows.augment(stub,F(a),F(m),graph_mode)[2][0][len(checks):]
    assert len(intrinsic)==27 and intrinsic.shape[1]==prefix
    extra = np.pad(intrinsic,((0,0),(0,tail)))
    return (*system[:2],[np.vstack((B,extra)) for B in blocks],*system[3:])
