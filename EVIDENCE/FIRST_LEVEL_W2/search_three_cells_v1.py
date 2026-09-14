"""Bounded candidate search. No mathematical conclusion rests on floating point."""
import itertools
import json
import random
import sys
from fractions import Fraction
from pathlib import Path

import numpy as np
from scipy.optimize import linprog

OUTPUT = Path(__file__).with_suffix('.json')
SIGNS = list(itertools.product((-1, 1), repeat=3))
Z = np.array([(1,) + s for s in SIGNS], dtype=float)
TETRAS = [[s for s in SIGNS if s[0]*s[1]*s[2] == parity]
          for parity in (-1, 1)]
A_EQ = np.zeros((4, 24))
for cell in range(3):
    A_EQ[:, cell*8:(cell+1)*8] = Z.T
B_EQ = np.array([1, 0, 0, 0], dtype=float)
A_UB = []
for tetra in TETRAS:
    for assignment in itertools.product(tetra, repeat=3):
        A_UB.append([sum(assignment[cell][j]*s[j] for j in range(3))
                     for cell in range(3) for s in SIGNS])
A_UB = np.array(A_UB, dtype=float)
B_UB = np.full(len(A_UB), 2.0)
RNG = random.Random(124010)
best_gap = 0.0
best = None
for trial in range(500):
    utilities = np.array([[RNG.randint(-3, 3) for _ in range(4)]
                          for cell in range(3)], dtype=int)
    objective = np.concatenate([Z @ utilities[cell] for cell in range(3)])
    result = linprog(-objective, A_ub=A_UB, b_ub=B_UB,
                     A_eq=A_EQ, b_eq=B_EQ, bounds=[(0, 1/8)]*24,
                     method='highs', options={'time_limit': 2.0})
    if not result.success:
        raise RuntimeError(result.message)
    physical = sum(max(sum(utilities[cell, j]*int(Z[k,j]) for j in range(4))
                       for cell in range(3)) for k in range(8))/8
    gap = -result.fun - physical
    if gap > best_gap + 1e-8:
        channels = [[str(Fraction(float(v)).limit_denominator(10000))
                     for v in result.x[cell*8:(cell+1)*8]] for cell in range(3)]
        best = {'trial': trial, 'utilities': utilities.tolist(),
                'joint_cell_weights': channels, 'signs': SIGNS,
                'relaxed_float': -result.fun, 'physical_float': physical,
                'gap_float': gap}
        best_gap = gap
        print(json.dumps(best), flush=True)
        OUTPUT.write_text(json.dumps(best, indent=2)+'\n')
    if gap >= 0.125 - 1e-8:
        break
print(json.dumps({'completed_trials':trial+1,'best_gap':best_gap}), flush=True)
if best is None:
    OUTPUT.write_text(json.dumps({'completed_trials':trial+1,'best_gap':0})+'\n')
