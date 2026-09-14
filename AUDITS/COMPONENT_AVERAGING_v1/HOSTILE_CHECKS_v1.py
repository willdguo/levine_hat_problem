"""Finite hostile-audit checks; supportive evidence, not universal coverage."""
from collections import Counter
from fractions import Fraction
from itertools import product
import hashlib
import json
from pathlib import Path
import random

ROOT = Path(__file__).resolve().parents[2]
INPUTS = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "CANDIDATES/COMPONENT_AVERAGING_v1/CANDIDATE_PROOF_v1.md": "0fe57e33a462501f7ddbeb0a91f2f8d7405d05133c1cabe3b8b0fb97b5a3d9bb",
    "CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md": "5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8",
    "AUDIT_CHECKLIST.md": "75b30a215ebfe17e9041e893dcf19a0401308027281b26b0d7c9fb21c1acdc46",
}
for name, expected in INPUTS.items():
    assert hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == expected

CHI = [[1 if (a & x).bit_count() % 2 == 0 else -1 for a in range(1, 16)] for x in range(16)]
L = [[((a & x).bit_count() % 2) ^ b for a in range(1, 16) for b in range(2)] for x in range(16)]

def canonical(p):
    names = {}
    return tuple(names.setdefault(v, len(names)) for v in p)

def components(p):
    adj = {v: set() for v in p}
    for i in range(0, 30, 2):
        u, v = p[i:i + 2]
        assert u != v
        adj[u].add(v)
        adj[v].add(u)
    result = []
    unseen = set(adj)
    while unseen:
        todo = [min(unseen)]
        seen = set()
        while todo:
            v = todo.pop()
            if v not in seen:
                seen.add(v)
                todo.extend(adj[v] - seen)
        unseen -= seen
        result.append(seen)
    return result

def merged(p, u, w, flip_component=None):
    q = list(p)
    if flip_component is not None:
        for i in range(0, 30, 2):
            if p[i] in flip_component:
                assert p[i + 1] in flip_component
                q[i], q[i + 1] = q[i + 1], q[i]
    return canonical(tuple(u if v == w else v for v in q))

def q_matrix(p):
    c = len(set(p))
    result = [[0] * c for _ in range(16)]
    for x in range(16):
        for a in range(15):
            result[x][p[2 * a]] += CHI[x][a]
            result[x][p[2 * a + 1]] -= CHI[x][a]
    return result

def function_law(p):
    q = q_matrix(p)
    return Counter(tuple(sum(s * v for s, v in zip(signs, row)) for row in q)
                   for signs in product((-1, 1), repeat=len(set(p))))

def fourier_score(p):
    law = function_law(p)
    return Fraction(15, 2) + Fraction(sum(max(f) * n for f, n in law.items()), 4 * 2 ** len(set(p)))

def direct_score(p):
    total = 0
    for bits in product((0, 1), repeat=len(set(p))):
        total += max(sum(bits[p[j]] * row[j] for j in range(30)) for row in L)
    return Fraction(total, 2 ** len(set(p)))

rng = random.Random(817263)
cases = []
# All orientations of one parallel-edge pair pattern are covered analytically;
# the finite cases below include reversed and alternating endpoint orientations.
cases.append(canonical([v for a in range(15) for v in ((0, 1) if a % 2 == 0 else (1, 0))]))
cases.append(canonical([v for a in range(15) for v in ((0, 1) if a < 7 else (2, 3))]))
cases.append(canonical([v for a in range(15) for v in ((0, 1 + a % 3) if a < 8 else (4, 5 + a % 2))]))
for _ in range(36):
    k = rng.randrange(2, 5)
    edge_groups = list(range(k)) + [rng.randrange(k) for _ in range(15 - k)]
    rng.shuffle(edge_groups)
    tokens = []
    # Components have parallel edges, arbitrary frequencies, and varied orientation.
    for g in edge_groups:
        pair = (2 * g, 2 * g + 1)
        tokens.extend(pair if rng.randrange(2) else pair[::-1])
    cases.append(canonical(tokens))
for c in range(2, 11):
    while True:
        p = list(range(c)) + [rng.randrange(c) for _ in range(30 - c)]
        rng.shuffle(p)
        if all(p[i] != p[i + 1] for i in range(0, 30, 2)):
            cases.append(canonical(p))
            break

normalization_checks = 0
conditional_law_checks = 0
score_merge_checks = 0
conditioned_assignments = 0
for p in cases:
    c = len(set(p))
    assert direct_score(p) == fourier_score(p)
    normalization_checks += 1
    comps = components(p)
    if len(comps) == 1:
        assert c <= 16
        continue
    u, w = min(comps[0]), min(comps[1])
    plus = merged(p, u, w)
    minus = merged(p, u, w, comps[1])
    assert len(components(plus)) == len(comps) - 1
    assert len(components(minus)) == len(comps) - 1
    assert len(set(plus)) == c - 1 == len(set(minus))
    q = q_matrix(p)
    conditioned = [Counter(), Counter()]
    for signs in product((-1, 1), repeat=c):
        f = tuple(sum(s * v for s, v in zip(signs, row)) for row in q)
        conditioned[0 if signs[u] == signs[w] else 1][f] += 1
        conditioned_assignments += 1
    # Equality of Counters checks the joint function law on all sixteen rows.
    assert conditioned[0] == function_law(plus)
    assert conditioned[1] == function_law(minus)
    conditional_law_checks += 2
    assert direct_score(p) == (direct_score(plus) + direct_score(minus)) / 2
    score_merge_checks += 1

leaf_count = 0
node_count = 0
def check_tree(p):
    global leaf_count, node_count
    node_count += 1
    comps = components(p)
    if len(comps) == 1:
        leaf_count += 1
        assert len(set(p)) == 16
        return
    u, w = min(comps[0]), min(comps[1])
    for child in (merged(p, u, w), merged(p, u, w, comps[1])):
        assert len(set(child)) == len(set(p)) - 1
        assert len(components(child)) == len(comps) - 1
        check_tree(child)

check_tree(tuple(range(30)))
assert leaf_count == 2 ** 14
assert node_count == 2 ** 15 - 1
assert Fraction(leaf_count, 2 ** 14) == 1

result = {
    "status": "PASS",
    "input_sha256": INPUTS,
    "exact_direct_vs_fourier_normalization_checks": normalization_checks,
    "entire_sixteen_row_conditional_law_checks": conditional_law_checks,
    "exact_score_merge_checks": score_merge_checks,
    "original_sign_assignments_checked_for_conditioning": conditioned_assignments,
    "thirty_singleton_full_construction_nodes": node_count,
    "thirty_singleton_full_construction_leaves": leaf_count,
    "all_thirty_singleton_leaves_connected_and_separated_with_classes": 16,
    "limitations": "Finite checks supplement the universal symbolic audit; they do not enumerate all partitions or prove the target bound.",
}
print(json.dumps(result, indent=2))
