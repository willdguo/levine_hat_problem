#!/usr/bin/env python3
"""Exact W5 low-cycle orbits and status-preserving union with frozen W4."""
from collections import Counter
from fractions import Fraction
import hashlib
import json
from pathlib import Path

folder = Path(__file__).resolve().parent
inputs = {
    "W4": (folder / "W4_high_cycle_witnesses_v2.jsonl", "ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94", 1001),
    "W5": (folder / "W5_low_cycle_witnesses_v1.jsonl", "c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42", 336),
}
output_path = folder / "W5_complete_local_orbit_summary_v1.json"
members_path = folder / "W5_complete_local_orbit_members_v1.jsonl"
assert not output_path.exists() and not members_path.exists()

def canonical(tokens):
    names = {}
    result = []
    for value in tokens:
        if value not in names:
            names[value] = len(names)
        result.append(names[value])
    return tuple(result)

def span(basis):
    result = [0]
    for vector in basis:
        if vector not in result:
            result += [item ^ vector for item in result[:]]
    return sorted(result)

def reverse(tokens, mask):
    return tuple(tokens[2*i+(b^((mask>>i)&1))] for i in range(7) for b in range(2))

linear_maps = []
for a in range(1,8):
    for b in range(1,8):
        if b == a:
            continue
        for c in range(1,8):
            if c in (a,b,a^b):
                continue
            mapping = tuple((a if x&1 else 0) ^ (b if x&2 else 0) ^ (c if x&4 else 0) for x in range(8))
            assert sorted(mapping) == list(range(8))
            linear_maps.append(mapping)
assert len(linear_maps) == len(set(linear_maps)) == 168

orientation_group = span([85,102,120,127])
assert len(orientation_group) == 16
for q in range(128):
    frequency_xor = 0
    for a in range(1,8):
        if q & (1 << (a-1)):
            frequency_xor ^= a
    assert (q in orientation_group) == (frequency_xor == 0)

def transport(tokens, mapping):
    result = [None] * 14
    for a in range(1,8):
        for b in range(2):
            result[2*(mapping[a]-1)+b] = tokens[2*(a-1)+b]
    return canonical(result)

def orbit_of(tokens):
    return {transport(reverse(tokens,mask),mapping) for mask in orientation_group for mapping in linear_maps}

def graph_parameters(tokens):
    C = max(tokens)+1
    assert set(tokens) == set(range(C))
    parent = list(range(C))
    def root(v):
        while parent[v] != v:
            v = parent[v]
        return v
    for i in range(7):
        u,v = tokens[2*i:2*i+2]
        assert u != v
        parent[root(u)] = root(v)
    k = len({root(v) for v in range(C)})
    return C,k,7-C+k

def literal_score(tokens):
    C = max(tokens)+1
    numerator = 0
    for assignment in range(1 << C):
        best = 0
        for row in range(8):
            value = 0
            for a in range(1,8):
                for b in range(2):
                    value += ((assignment >> tokens[2*(a-1)+b]) & 1) * (((a & row).bit_count() & 1) ^ b)
            best = max(best,value)
        numerator += best
    return numerator,1 << C

def overlaps(tokens):
    result = []
    for a in range(1,8):
        for b in range(a+1,8):
            c = a ^ b
            if c > b:
                result.append({"frequencies":[a,b,c],"classes":[tokens[2*(f-1)+z] for f in (a,b,c) for z in range(2)]})
    return result

universe_by_score = {}
source_records = {}
source_universes = {"W4":set(),"W5":set()}
input_histograms = {}
for source,(path,digest,count) in inputs.items():
    assert hashlib.sha256(path.read_bytes()).hexdigest() == digest
    records = [json.loads(line) for line in path.read_text().splitlines()]
    assert len(records) == count
    histogram = Counter()
    for record in records:
        tokens = tuple(record["tokens"])
        assert len(tokens) == 14
        C,k,beta = graph_parameters(tokens)
        assert (C,k,beta) == (record["C"],record["k"],record["beta"])
        assert 2 <= C <= 14
        assert (beta >= 3) if source == "W4" else (beta <= 2)
        value = Fraction(record["numerator"],record["denominator"])
        assert value > 5
        assert record["denominator"] == 1 << C
        histogram[str(value)] += 1
        group = span(record["group_basis"])
        assert set(orientation_group) <= set(group)
        if source == "W5":
            assert k == 1 and group == orientation_group
        key = source + ":" + str(record["record"])
        assert key not in source_records
        source_records[key] = (canonical(tokens), value)
        expanded = {canonical(reverse(tokens,mask)) for mask in group}
        universe_by_score.setdefault(value,set()).update(expanded)
        source_universes[source].update(expanded)
    input_histograms[source] = dict(sorted(histogram.items()))
assert source_universes["W4"].isdisjoint(source_universes["W5"])
all_universe = set()
for value,universe in universe_by_score.items():
    assert all_universe.isdisjoint(universe)
    all_universe.update(universe)

# The literal sharp catalogue in S-0001. Masks use actual frequency bits;
# frequencies are transported only after their endpoint constants are fixed.
templates = {
    "T0": (0,1,0,1,2,3,0,2,1,2,1,3,0,3),
    "T1": (0,1,0,1,0,2,0,3,1,3,1,3,0,3),
    "T2": (0,1,0,1,2,3,0,4,1,4,1,4,0,4),
    "T3": (0,1,0,2,0,3,0,4,1,4,2,4,3,4),
    "T4": (0,1,0,2,0,3,0,4,1,4,2,4,4,5),
}
catalogue = set()
catalogue_sizes = {}
for name,tokens in templates.items():
    members = set()
    for q in range(128):
        p75 = (q & 75).bit_count() & 1
        if name in ("T0","T1","T2"):
            allowed = p75 == 0 and (q & 51).bit_count() % 2 == 0
        else:
            allowed = p75 == (name == "T4") and (q & 45).bit_count() % 2 == 0 and (q & 30).bit_count() % 2 == 0
        if allowed:
            for mapping in linear_maps:
                members.add(transport(reverse(tokens,q),mapping))
    assert catalogue.isdisjoint(members)
    catalogue.update(members)
    catalogue_sizes[name] = len(members)
assert len(catalogue) == 3920
assert catalogue == universe_by_score[Fraction(81,16)]

named_nonsharp = {
    "N3": (0,1,0,2,0,3,0,4,1,4,2,4,3,5),
    "N7": (0,1,0,2,3,5,0,4,1,4,2,4,0,3),
    "M1": (0,1,0,1,0,2,0,3,0,4,3,1,4,1),
    "M2": (0,1,0,1,0,2,0,3,1,3,4,3,2,3),
    "M3": (0,1,0,1,0,2,0,3,3,1,4,1,0,4),
    "M4": (0,1,0,1,2,3,0,2,1,2,1,3,4,2),
    "M5": (0,1,0,2,0,3,0,4,1,2,2,4,3,4),
    "M6": (0,1,0,2,1,2,0,3,1,3,2,4,0,4),
}
orbits = []
covered_ids = set()
with members_path.open("w") as members_file:
    for value in sorted(universe_by_score,reverse=True):
        universe = universe_by_score[value]
        remaining = set(universe)
        while remaining:
            representative = min(remaining)
            orbit = orbit_of(representative)
            assert representative == min(orbit)
            assert orbit <= universe and orbit <= remaining
            remaining.difference_update(orbit)
            C,k,beta = graph_parameters(representative)
            numerator,denominator = literal_score(representative)
            assert Fraction(numerator,denominator) == value
            record_ids = sorted(key for key,(tokens,score) in source_records.items() if score == value and tokens in orbit)
            assert record_ids and covered_ids.isdisjoint(record_ids)
            covered_ids.update(record_ids)
            named = sorted(name for name,tokens in named_nonsharp.items() if canonical(tokens) in orbit)
            assert len(named) <= 1
            orbit_id = len(orbits)+1
            item = {
                "orbit":orbit_id, "inherited_name":named[0] if named else None,
                "score":str(value), "numerator":numerator, "denominator":denominator,
                "C":C,"k":k,"beta":beta,"tokens":representative,
                "ordered_edges":[representative[2*i:2*i+2] for i in range(7)],
                "orbit_size":len(orbit),"source_record_ids":record_ids,
                "degrees":[representative.count(v) for v in range(C)],
                "line_overlaps":overlaps(representative),
            }
            orbits.append(item)
            for tokens in sorted(orbit):
                members_file.write(json.dumps({"orbit":orbit_id,"score":str(value),"tokens":tokens},separators=(",",":"))+"\n")
assert covered_ids == set(source_records)
assert sum(item["orbit_size"] for item in orbits) == len(all_universe)
assert {item["inherited_name"] for item in orbits if item["inherited_name"]} == set(named_nonsharp)
summary = {
    "status":"complete","mathematical_status":"self-audited; W4 classification inherited at self-audited status",
    "inputs":{name:{"path":str(data[0]),"sha256":data[1],"records":data[2]} for name,data in inputs.items()},
    "input_score_histograms":input_histograms,
    "linear_maps":len(linear_maps),"orientation_masks":orientation_group,
    "expanded_partitions_by_source":{name:len(items) for name,items in source_universes.items()},
    "partitions_by_score":{str(value):len(items) for value,items in sorted(universe_by_score.items())},
    "explicit_labelled_partitions":len(all_universe),
    "sharp_catalogue_exact_match":True,"sharp_catalogue_size":len(catalogue),"sharp_template_sizes":catalogue_sizes,
    "orbit_count":len(orbits),"orbits":orbits,
    "members_sha256":hashlib.sha256(members_path.read_bytes()).hexdigest(),
}
output_path.write_text(json.dumps(summary,indent=2)+"\n")
print(json.dumps({"status":"complete","partitions_by_score":summary["partitions_by_score"],"sharp_catalogue_exact_match":True,"orbits":[{key:item[key] for key in ("orbit","inherited_name","score","C","k","beta","ordered_edges","orbit_size")} for item in orbits]}))
