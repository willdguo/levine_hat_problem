#!/usr/bin/env python3
"""Exact full-tuple GL/row-translation/common-reversal orbit decomposition."""
import hashlib
import json
from pathlib import Path

folder = Path(__file__).resolve().parent
input_path = folder / "W4_high_cycle_witnesses_v2.jsonl"
output_path = folder / "W4_high_cycle_orbit_summary_v1.json"
members_path = folder / "W4_high_cycle_orbit_members_v1.jsonl"
assert not output_path.exists() and not members_path.exists()
assert hashlib.sha256(input_path.read_bytes()).hexdigest() == "ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94"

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
            mapping = [0] * 8
            for x in range(8):
                mapping[x] = (a if x&1 else 0) ^ (b if x&2 else 0) ^ (c if x&4 else 0)
            assert sorted(mapping) == list(range(8))
            linear_maps.append(tuple(mapping))
assert len(linear_maps) == len(set(linear_maps)) == 168

orientation_group = span([85,102,120,127])
assert len(orientation_group) == 16

def transport(tokens, mapping):
    result = [None] * 14
    for a in range(1,8):
        for b in range(2):
            result[2*(mapping[a]-1)+b] = tokens[2*(a-1)+b]
    return canonical(result)

records = [json.loads(line) for line in input_path.read_text().splitlines()]
assert len(records) == 1001
target = [record for record in records if record["numerator"]*32 == 161*record["denominator"]]
assert len(target) == 840
universe = set()
source_records = {}
for record in target:
    assert (record["C"],record["k"],record["beta"]) == (5,1,3)
    group = span(record["group_basis"])
    assert group == orientation_group
    representative = canonical(record["tokens"])
    source_records[record["record"]] = representative
    for mask in group:
        universe.add(canonical(reverse(record["tokens"],mask)))

# Python sets compare the full tuples for equality. No hash digest or graph
# invariant is used as an identity or as evidence of isomorphism.
remaining = set(universe)
orbits = []
with members_path.open("w") as members:
    while remaining:
        representative = min(remaining)
        orbit = set()
        for mask in orientation_group:
            oriented = reverse(representative,mask)
            for mapping in linear_maps:
                orbit.add(transport(oriented,mapping))
        assert representative == min(orbit)
        assert orbit <= universe
        assert orbit <= remaining
        remaining.difference_update(orbit)
        orbit_id = len(orbits) + 1
        record_ids = sorted(key for key,value in source_records.items() if value in orbit)
        overlaps = []
        for a in range(1,8):
            for b in range(a+1,8):
                c = a ^ b
                if c > b:
                    frequencies = [a,b,c]
                    overlaps.append({"frequencies":frequencies,"classes":[representative[2*(f-1)+z] for f in frequencies for z in range(2)]})
        degrees = [representative.count(v) for v in range(5)]
        orbits.append({"orbit":orbit_id,"tokens":representative,"ordered_edges":[representative[2*i:2*i+2] for i in range(7)],"orbit_size":len(orbit),"classifier_record_ids":record_ids,"degrees":degrees,"line_overlaps":overlaps})
        for tokens in sorted(orbit):
            members.write(json.dumps({"orbit":orbit_id,"tokens":tokens},separators=(",",":"))+"\n")

assert sum(len(orbit["classifier_record_ids"]) for orbit in orbits) == 840
assert sum(orbit["orbit_size"] for orbit in orbits) == len(universe)
summary = {
    "status":"complete", "input_sha256":hashlib.sha256(input_path.read_bytes()).hexdigest(),
    "source_records":len(target), "explicit_labelled_partitions":len(universe),
    "linear_maps":len(linear_maps), "orientation_masks":orientation_group,
    "orbit_count":len(orbits), "orbits":orbits,
    "members_sha256":hashlib.sha256(members_path.read_bytes()).hexdigest(),
}
output_path.write_text(json.dumps(summary,indent=2)+"\n")
print(json.dumps({"status":"complete","orbits":len(orbits),"partitions":len(universe),"orbit_sizes":[orbit["orbit_size"] for orbit in orbits],"templates":[orbit["ordered_edges"] for orbit in orbits]}))
