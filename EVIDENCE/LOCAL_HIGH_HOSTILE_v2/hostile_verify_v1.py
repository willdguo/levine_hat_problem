#!/usr/bin/env python3
"""Proof-aware hostile validation, independent tuple/orbit/score checks."""
from pathlib import Path
from fractions import Fraction
from collections import Counter
import hashlib
import itertools
import json

HERE = Path(__file__).resolve().parent
ORIGINAL = HERE.parent / 'LOCAL_STRUCTURE'
OUT = HERE / 'hostile_verification_v1.json'
assert not OUT.exists()

def canonical(t):
    names = {}
    return tuple(names.setdefault(v, len(names)) for v in t)

def flip(t, q):
    return tuple(t[2*a+(b ^ (q >> a & 1))] for a in range(7) for b in range(2))

def group(generators):
    values = {0}
    for g in generators:
        values |= {v ^ g for v in values}
    return values

def parity(v):
    return v.bit_count() % 2

# Direct original score: each row activates exactly its seven literal tokens.
# Every independent class assignment and every row, including zero, is used.
def score(t):
    C = len(set(t))
    assert set(t) == set(range(C))
    active = [[t[2*(a-1)+(1 ^ parity(a & x))] for a in range(1,8)] for x in range(8)]
    numerator = 0
    for s in range(1 << C):
        numerator += max(sum(s >> v & 1 for v in row) for row in active)
    return Fraction(numerator, 1 << C)

def components(t):
    groups = [{v} for v in set(t)]
    for a in range(7):
        u,v = t[2*a:2*a+2]
        assert u != v
        left = next(g for g in groups if u in g)
        right = next(g for g in groups if v in g)
        if left is not right:
            left.update(right)
            groups.remove(right)
    return groups

LINES = [(a,b,a^b) for a in range(1,8) for b in range(a+1,8) if (a^b)>b]
H = {q for q in range(128) if __import__('functools').reduce(int.__xor__, (a for a in range(1,8) if q >> (a-1) & 1), 0) == 0}
assert H == group([85,102,120,127]) and len(H) == 16
MAPS = []
for i,j,k in itertools.permutations(range(1,8), 3):
    if k == i ^ j:
        continue
    m = [((i if x&1 else 0) ^ (j if x&2 else 0) ^ (k if x&4 else 0)) for x in range(8)]
    assert sorted(m) == list(range(8))
    MAPS.append(m)
assert len(MAPS) == 168 and len({tuple(m) for m in MAPS}) == 168

def transport(t,m,q):
    u = [None]*14
    for a in range(1,8):
        for b in range(2):
            u[2*(m[a]-1)+b] = t[2*(a-1)+(b ^ (q >> (a-1) & 1))]
    return canonical(u)

def orbit(t):
    return {transport(t,m,q) for m in MAPS for q in H}

def overlaps(t):
    return [{'frequencies': list(line), 'classes': [t[2*(a-1)+b] for a in line for b in range(2)]} for line in LINES]

def pairs(s):
    return tuple(int(c) for pair in s.split(',') for c in pair)

specs = [
    (1,'S1','01,01,02,03,13,13,03','81/16',672),
    (2,'S2','01,01,23,02,12,13,03','81/16',1344),
    (3,'S3','01,01,23,04,14,14,04','81/16',112),
    (4,'S4','01,02,03,04,14,24,34','81/16',448),
    (5,'S5','01,02,03,04,14,24,54','81/16',1344),
    (6,'M1','01,01,02,03,04,31,41','161/32',1344),
    (7,'M2','01,01,02,03,13,43,23','161/32',2688),
    (8,'M3','01,01,02,03,31,41,04','161/32',1344),
    (9,'M4','01,01,23,02,12,13,42','161/32',2688),
    (10,'M5','01,02,03,04,12,24,34','161/32',2688),
    (11,'N3','01,02,03,04,14,24,35','161/32',1344),
    (12,'M6','01,02,12,03,13,24,04','161/32',2688),
    (13,'N7','01,02,35,04,14,24,03','161/32',1344),
    (14,'U','01,02,12,03,14,15,06','321/64',1344),
]
expected = {}
orbit_details = []
for oid,name,s,rat,size in specs:
    t = canonical(pairs(s))
    value = Fraction(rat)
    assert score(t) == value
    members = orbit(t)
    assert len(members) == size
    assert not set(expected).intersection(members)
    for t in members:
        expected[t] = (oid,rat)
    orbit_details.append({'orbit':oid,'name':name,'size':size,'score':rat})
assert len(expected) == 21392

saved = {}
for line in (ORIGINAL / 'W5_complete_local_orbit_members_v1.jsonl').read_text().splitlines():
    r = json.loads(line)
    t = tuple(r['tokens'])
    assert len(t) == 14 and canonical(t) == t
    assert all(t[2*a] != t[2*a+1] for a in range(7))
    assert 2 <= len(set(t)) <= 14
    assert t not in saved
    saved[t] = (r['orbit'],r['score'])
assert saved == expected
for index,(t,(oid,rat)) in enumerate(saved.items(),1):
    assert score(t) == Fraction(rat), (index,t,rat)
    if index % 4000 == 0:
        print('literal member scores checked', index, flush=True)

expanded = {}
records_by_branch = {}
record_lookup = {}
for branch,filename,count in [('W4','W4_high_cycle_witnesses_v2.jsonl',1001),('W5','W5_low_cycle_witnesses_v1.jsonl',336)]:
    records = [json.loads(line) for line in (ORIGINAL / filename).read_text().splitlines()]
    assert len(records) == count
    branch_members = {}
    for index,r in enumerate(records,1):
        assert r['record'] == index
        t = tuple(r['tokens'])
        assert len(t) == 14 and len(r['unordered_edges']) == 7
        C = len(set(t))
        assert set(t) == set(range(C))
        comps = components(t)
        k = len(comps)
        beta = 7-C+k
        assert (C,k,beta) == (r['C'],r['k'],r['beta'])
        assert (beta>=3) if branch == 'W4' else (0<=beta<=2)
        assert 0 <= r['q'] < 128
        edges = r['unordered_edges']
        assert all(len(e)==2 and 0<=e[0]<e[1]<C for e in edges)
        assert t == tuple(edges[a][b ^ (r['q'] >> a & 1)] for a in range(7) for b in range(2))
        assert r['line_overlaps'] == overlaps(t)
        assert r['denominator'] == 1 << C
        value = Fraction(r['numerator'],r['denominator'])
        assert value > 5 and score(t) == value
        component_masks = [sum(1<<a for a in range(7) if t[2*a] in comp) for comp in comps]
        genuine_group = group([85,102,120]+component_masks)
        assert group(r['group_basis']) == genuine_group
        assert len(genuine_group) == 1 << len(r['group_basis'])
        assert r['q'] == min(r['q'] ^ g for g in genuine_group)
        for g in genuine_group:
            u = canonical(flip(t,g))
            assert u in saved and Fraction(saved[u][1]) == value
            assert u not in branch_members or branch_members[u] == str(value)
            branch_members[u] = str(value)
        record_lookup[f'{branch}:{index}'] = (canonical(t),str(value))
    assert set(expanded).isdisjoint(branch_members)
    expanded.update(branch_members)
    records_by_branch[branch] = {'records':len(records),'expanded_tuples':len(branch_members)}
assert expanded == {t:v[1] for t,v in saved.items()}
assert records_by_branch == {'W4':{'records':1001,'expanded_tuples':16016},'W5':{'records':336,'expanded_tuples':5376}}

summary = json.loads((ORIGINAL / 'W5_complete_local_orbit_summary_v1.json').read_text())
assert summary['orbit_count'] == 14 and summary['explicit_labelled_partitions'] == 21392
covered_ids = set()
for r in summary['orbits']:
    oid = r['orbit']
    t = tuple(r['tokens'])
    members = {u for u,(i,_) in saved.items() if i==oid}
    assert t == min(members)
    assert r['ordered_edges'] == [list(t[2*a:2*a+2]) for a in range(7)]
    assert r['line_overlaps'] == overlaps(t)
    C = len(set(t)); k = len(components(t))
    assert (C,k,7-C+k)==(r['C'],r['k'],r['beta'])
    assert r['degrees'] == [t.count(v) for v in range(C)]
    assert Fraction(r['numerator'],r['denominator']) == score(t) == Fraction(r['score'])
    assert r['denominator'] == 1 << C and r['orbit_size'] == len(members)
    ids = {key for key,(u,rat) in record_lookup.items() if u in members}
    assert len(r['source_record_ids']) == len(ids) and set(r['source_record_ids']) == ids
    assert not covered_ids.intersection(ids)
    covered_ids |= ids
assert covered_ids == set(record_lookup)

template_specs = ['01,01,23,02,12,13,03','01,01,02,03,13,13,03','01,01,23,04,14,14,04','01,02,03,04,14,24,34','01,02,03,04,14,24,45']
sharp = set()
template_sizes = []
for index,s in enumerate(template_specs):
    t = pairs(s)
    if index < 3:
        masks = [q for q in range(128) if not parity(q&75) and not parity(q&51)]
    else:
        masks = [q for q in range(128) if parity(q&75)==(index==4) and not parity(q&45) and not parity(q&30)]
    members = {transport(t,m,q) for m in MAPS for q in masks}
    assert sharp.isdisjoint(members)
    sharp |= members
    template_sizes.append(len(members))
assert template_sizes == [1344,672,112,448,1344]
assert sharp == {t for t,(oid,rat) in saved.items() if rat=='81/16'}

# Independently derive the complete raw recursion count by its exact recurrence.
row = [1]+[0]*14
for depth in range(7):
    row = [C*(C-1)//2*row[C] + ((C-1)*row[C-1] if C>=1 else 0) + (row[C-2] if C>=2 else 0) for C in range(15)]
assert row == [0,0,1,728,27265,210414,587893,764256,534298,217980,54348,8400,791,42,1]

# New, exhaustive range computation by all 128 constants (including unused bits).
ranges = []
for A in range(128):
    best = 0
    for s in range(128):
        values = [sum((parity(a&x) ^ (s>>(a-1)&1)) for a in range(1,8) if A>>(a-1)&1) for x in range(8)]
        best = max(best, max(values)-min(values))
    ranges.append(best)
for filename in ['W4_high_cycle_summary_v2.json','W5_low_cycle_summary_v1.json']:
    data = json.loads((ORIGINAL/filename).read_text())
    assert data['r0_by_frequency_mask'] == ranges
    assert data['raw_by_C'] == row[:len(data['raw_by_C'])]

result = {'status':'complete','literal_member_score_checks':len(saved),'literal_record_score_checks':len(record_lookup),'exact_seed_scores_and_orbits':orbit_details,'records_by_branch':records_by_branch,'literal_sharp_set_exact_match':True,'sharp_template_sizes':template_sizes,'all_original_record_ids_and_overlaps_checked':True,'full_retained_tuple_orbit_score_map_exact_match':True,'range_masks_recomputed':128,'raw_leaf_total':sum(row),'score_histogram':dict(Counter(v[1] for v in saved.values()))}
OUT.write_text(json.dumps(result,indent=2,sort_keys=True)+'\n')
print(json.dumps(result,sort_keys=True),flush=True)
