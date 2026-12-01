"""Wide-integer replay of every shared-restriction seven-hat incompatibility test."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import lcm
from pathlib import Path
import importlib.util
import numpy as np

ROOT = Path(__file__).resolve().parents[1] / "RELEASE_SHARP_BUILD/contributions/root/seven"
spec = importlib.util.spec_from_file_location("seven_release", ROOT / "verify.py")
release = importlib.util.module_from_spec(spec)
spec.loader.exec_module(release)


def get(t,n):
    edges, weights = t
    den = lcm(*(v.denominator for v in weights))
    labels = tuple(dict.fromkeys(k for e in edges for k in e))
    k = len(labels)
    local = {j:i for i,j in enumerate(labels)}
    rows = np.arange(1<<k,dtype=np.int64)
    signs = 2*((rows[:,None]>>np.arange(k))&1)-1
    cuts = np.stack([(signs[:,local[i]]-signs[:,local[j]])//2 for i,j in edges],axis=1)
    scores = (cuts*np.array([int(w*den) for w in weights],dtype=np.int64))@release.CH.astype(np.int64)
    loss = scores.max(axis=1)[:,None]-scores
    words = np.arange(1<<n,dtype=np.int64)
    ids = sum((((words>>j)&1)<<i) for i,j in enumerate(labels))
    return loss[ids], den


def main():
    models = release.models()
    counts = Counter()
    max_integer_bound = max_union = 0
    for a, key, b, first, second in release.P.gen(models):
        n = 1+max(i for t in (first,second) for e in t[0] for i in e)
        d1, b1 = get(first,n)
        d2, b2 = get(second,n)
        den = lcm(b1,b2)
        raw_bound = 2*sum(w for t in (first,second) for w in t[1])*den
        max_integer_bound = max(raw_bound,max_integer_bound)
        max_union = max(n,max_union)
        # Enumerate all 32 compatible full-frequency pairs.
        candidates = [d1[:,r]*(den//b1)+d2[:,r^b]*(den//b2)
                      for r,b in product(range(16),(0,8))]
        cheapest = Fraction(int(np.min(candidates,axis=0).sum()),den*(1<<n))
        test = cheapest >= models[release.P.KEY][2] + models[key][2] - 2*release.P.L
        narrow, outcome = release.first_test(first,second,models[release.P.KEY][2],models[key][2])
        assert cheapest==narrow and outcome==test
        if key!=release.P.KEY:assert test
        counts['cross' if key!=release.P.KEY else 'self'] += 1
        counts['excluded' if test else 'product'] += 1
    assert counts=={'cross':13776,'self':960,'excluded':14706,'product':30}
    assert (max_integer_bound,max_union)==(896,12)
    print(dict(counts), 'largest scaled loss bound', max_integer_bound,'largest union',max_union)


if __name__ == '__main__':
    main()
