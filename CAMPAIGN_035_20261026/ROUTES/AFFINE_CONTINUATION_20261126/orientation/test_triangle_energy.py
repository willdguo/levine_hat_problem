"""Finite auxiliary-energy probe. This is not an optimizer of Levine win probability."""
from fractions import Fraction
from itertools import permutations, product
from pathlib import Path
import json

import numpy as np

rng = np.random.default_rng(271126)
root = Path(__file__).resolve().parent

def probe(n, m, starts=100):
    inputs = np.array(list(product(range(4), repeat=n)))
    # The rows are three times the centered indicator on the three mixed states.
    design = np.concatenate([np.stack([3*(inputs[:, j] == k).astype(int)
                             - (inputs[:, j] != 0) for k in (1, 2, 3)], axis=1)
                             for j in range(n)], axis=1)
    roots = []
    for c in range(m):
        for a, b in permutations(range(3), 2):
            z = np.zeros(3*m, dtype=int)
            z[3*c+a], z[3*c+b] = 1, -1
            roots.append(z)
    roots = np.asarray(roots)
    best = -1
    for start in range(starts):
        choices = rng.integers(len(roots), size=len(inputs))
        for step in range(50):
            x = roots[choices].T @ design
            logits = (design @ x.T) @ roots.T
            new = np.argmax(logits, axis=1)
            # Preserve the previous maximizer on a tie.
            new = np.where(logits[np.arange(len(inputs)),choices] == logits.max(axis=1),
                           choices, new)
            if np.array_equal(choices,new):
                break
            choices = new
        tensor = roots[choices].T @ design
        score = int((tensor*tensor).sum())
        if score > best:
            best, witness = score, choices.tolist()
    frac = Fraction(best,9*len(inputs)**2)
    return dict(input_components=n, output_components=m, starts=starts,
                best_sampled_energy=str(frac), witness=witness)
records = [probe(n,m) for n in range(1,4) for m in range(1,4)]
(root/'triangle_energy_sample.json').write_text(json.dumps(records,indent=2)+'\n')
for row in records:
    print(row['input_components'],row['output_components'],row['best_sampled_energy'])
