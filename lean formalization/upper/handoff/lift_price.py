"""Suggest integer prices for difficult Walsh lifts.

From the upper project, with NumPy and SciPy available, try

    python3 -B handoff/lift_price.py 5/1313 97
    python3 -B handoff/lift_price.py 6/491

Arguments after the chart are binary normals written as decimal integers.
Their common kernel selects the cuts to price. With no normals the search
uses the entire chart. The floating-point solver only suggests a direction.
The routine reports its rounded price and an integer margin. The actual Lean
proof checks every use of a price, independently of this program.
"""
from argparse import ArgumentParser

import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, eye, hstack, kron

from adaptive_walsh import BITS, SIMPLEX, cuts, data


def inequalities(words, normals=()):
    """For each cut, give the 16 linear forms whose maximum is its cost."""
    addresses = np.arange(len(words))
    for u in normals:
        if not 0 < u < len(words):
            raise ValueError(f"normal {u} outside this address space")
        addresses = addresses[[not (int(a & u).bit_count() & 1) for a in addresses]]
    hits = (np.asarray(words)[addresses, None] & SIMPLEX).ravel()
    return (((hits[:, None] >> np.arange(15)) & 1) @ BITS.T).astype(np.int64)


def margin(forms, price):
    """Sixteen times the mass per cut, less five times the total cost."""
    m = len(forms) // 16
    top = (forms @ price).reshape(m, 16).max(axis=1)
    return int(16 * m * price.sum() - 5 * top.sum())


def propose(words, normals=()):
    forms = inequalities(words, normals)
    n = len(forms) // 16
    # Each epigraph variable bounds the 16 costs for one cut. Fixing
    # the total mass removes the scaling freedom of the 15 prices.
    matrix = hstack([csr_matrix(forms), -kron(eye(n), np.ones((16, 1)))])
    solution = linprog(np.r_[np.zeros(15), np.ones(n)], A_ub=matrix,
                       b_ub=np.zeros(16 * n), A_eq=np.r_[np.ones(15), np.zeros(n)][None, :],
                       b_eq=[1], method="highs")
    if not solution.success:
        raise ValueError(solution.message)
    # Use only the small integer weights supported by the packed tests.
    scaled = np.arange(1, 8193)[:, None] * solution.x[:15]
    rounded = np.rint(scaled).astype(np.int64)
    mass = rounded.sum(axis=1)
    valid = (mass > 0) & (mass <= 8192) & (rounded.min(axis=1) >= 0)
    if not valid.any():
        raise ValueError("no bounded integer price")
    error = np.max(np.abs(scaled - rounded), axis=1)
    index = np.argmin(np.where(valid, error + np.arange(len(mass)) * 1e-8, np.inf))
    price = rounded[index]
    return tuple(map(int, price)), margin(forms, price)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("chart", metavar="RANK/ID")
    parser.add_argument("normals", type=int, nargs="*")
    args = parser.parse_args()
    key = tuple(map(int, args.chart.split("/")))
    rows, _ = data()
    price, slack = propose(cuts(rows[key][1]), args.normals)
    print(price)
    print(f"Integer margin {slack}. A nonnegative margin pays for this lift.")
