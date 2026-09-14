#!/usr/bin/env python3
"""Fresh hostile verifier. No candidate source, payload, or auxiliary premise."""
from fractions import Fraction
from hashlib import sha256
from itertools import product
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
INPUTS = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "AUDIT_CHECKLIST.md": "82163c58778099608185083cd1d0495f177780c43367398eb8de819193fd82f3",
    "CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md": "a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa",
    "CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md": "4362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f",
}
for name, expected in INPUTS.items():
    assert sha256((ROOT / name).read_bytes()).hexdigest() == expected, name

# Transcribed directly from the ordered endpoint table, retaining b orientation.
ENDPOINTS = [None, (0,5), (4,2), (1,2), (1,5), (1,0), (1,5), (4,5),
             (0,4), (0,1), (0,2), (5,3), (4,3), (1,3), (2,3), (0,5)]

def parity(n):
    return n.bit_count() % 2

def linear_image(basis, t):
    answer = 0
    for bit, vector in enumerate(basis):
        if (t >> bit) & 1:
            answer ^= vector
    return answer

def bases(vectors):
    for basis in product(vectors, repeat=3):
        if len({linear_image(basis, t) for t in range(8)}) == 8:
            yield basis

def canonical(tokens):
    names = {}
    result = []
    for label in tokens:
        if label not in names:
            names[label] = len(names)
        result.append(names[label])
    return tuple(result)

proof = (ROOT / "CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md").read_text()
parts = proof.split("## ")
section1 = next(s for s in parts if s.startswith("1."))
section2 = next(s for s in parts if s.startswith("2."))
section4 = next(s for s in parts if s.startswith("4."))

def numeric_table(section, width):
    answer = {}
    for line in section.splitlines():
        if not line.startswith("|"):
            continue
        cells = [s.strip() for s in line.strip().strip("|").split("|")]
        if cells[0].isdigit() and len(cells) == width:
            key = int(cells[0])
            assert key not in answer
            answer[key] = cells[1:]
    return answer

printed_pairs = numeric_table(section1, 3)
assert set(printed_pairs) == set(range(1,16))
assert all(tuple(map(int, printed_pairs[a])) == ENDPOINTS[a] for a in range(1,16))
printed_planes = numeric_table(section2, 2)
assert set(printed_planes) == set(range(1,16))
printed_maxima = numeric_table(section4, 17)
assert set(printed_maxima) == set(range(64))
printed_maxima = {m: list(map(int, row)) for m, row in printed_maxima.items()}
sum_lines = [line for line in section4.splitlines() if line.startswith("| Sum |")]
assert len(sum_lines) == 1
printed_sums = [int(s.strip()) for s in sum_lines[0].strip().strip("|").split("|")[1:]]
assert len(printed_sums) == 16

assert all(left != right for left, right in ENDPOINTS[1:])
classes = {c: [(a,b) for a in range(1,16) for b in range(2)
               if ENDPOINTS[a][b] == c] for c in range(6)}
assert all(classes.values())
assert sum(map(len, classes.values())) == 30

# Literal catalog is built from only the five templates and parity constraints
# supplied in S-0001. Frequencies and ordered endpoints are both retained.
templates = ["01 01 23 02 12 13 03", "01 01 02 03 13 13 03",
             "01 01 23 04 14 14 04", "01 02 03 04 14 24 34",
             "01 02 03 04 14 24 45"]
gl3 = list(bases(range(1,8)))
assert len(gl3) == 168
catalog = set()
allowed_q_counts = []
for template_index, template in enumerate(templates):
    template_pairs = [tuple(map(int, pair)) for pair in template.split()]
    allowed = []
    for q in range(128):
        if template_index <= 2:
            valid = parity(q & 75) == 0 and parity(q & 51) == 0
        else:
            valid = (parity(q & 75) == (template_index == 4)
                     and parity(q & 45) == 0 and parity(q & 30) == 0)
        if valid:
            allowed.append(q)
            oriented = [pair[::-1] if (q >> i) & 1 else pair
                        for i, pair in enumerate(template_pairs)]
            for basis in gl3:
                tokens = [None] * 14
                for a in range(1,8):
                    image = linear_image(basis, a)
                    tokens[2*(image-1):2*image] = oriented[a-1]
                assert all(t is not None for t in tokens)
                catalog.add(canonical(tokens))
    allowed_q_counts.append(len(allowed))
assert len(catalog) == 3920

domains = [(z, [a for a in range(1,16) if parity(a & z) == 0]) for z in range(1,16)]
domains.append(("Global", list(range(1,16))))
output_domains = []
all_scores = []
observed_maxima = [[None] * 16 for _ in range(64)]
column_sums = []
rows_checked = 0
for column, (z, frequencies) in enumerate(domains):
    local_classes = {c: [(a,b) for (a,b) in tokens if a in frequencies]
                     for c, tokens in classes.items()}
    local_classes = {c: tokens for c, tokens in local_classes.items() if tokens}
    surviving = sorted(local_classes)
    absent = sorted(set(range(6)) - set(surviving))
    assert sum(map(len, local_classes.values())) == 2*len(frequencies)
    if z != "Global":
        assert len(frequencies) == 7
        assert list(map(int, printed_planes[z][0].split(","))) == frequencies
        assert absent == {2:[2], 8:[3], 10:[4]}.get(z, [])
        h_bases = list(bases(frequencies))
        assert len(h_bases) == 168
        chosen_basis = h_bases[0]
        row_images = [tuple(parity(a & x) for a in chosen_basis) for x in range(16)]
        distinct_rows = set(row_images)
        assert len(distinct_rows) == 8
        assert all(row_images.count(row) == 2 for row in distinct_rows)
        catalog_hits = 0
        for basis in h_bases:
            transported = [ENDPOINTS[linear_image(basis, t)][b]
                           for t in range(1,8) for b in range(2)]
            catalog_hits += canonical(transported) in catalog
        assert catalog_hits == 0
        local_data = {"basis": chosen_basis, "all_bases_checked": len(h_bases),
                      "catalog_hits": catalog_hits}
    else:
        local_data = {}
    maxima = []
    compressed_assignment_maxima = {}
    compressed_assignment_counts = {}
    for m in range(64):
        scores = []
        for x in range(16):
            # Direct evaluation of each original token. This does not use the
            # candidate's least-set-bit recurrence or range identity.
            value = sum(((m >> ENDPOINTS[a][b]) & 1) * (parity(a & x) ^ b)
                        for a in frequencies for b in range(2))
            assert isinstance(value, int)
            scores.append(value)
            all_scores.append([str(z), m, x, value])
            rows_checked += 1
        if z != "Global":
            assert all(scores[x] == scores[x ^ z] for x in range(16))
        maximum = max(scores)
        assert maximum == printed_maxima[m][column], (z, m, maximum, printed_maxima[m][column])
        observed_maxima[m][column] = maximum
        maxima.append({"state": m, "scores": scores, "maximum": maximum,
                       "maximizing_rows": [x for x in range(16) if scores[x] == maximum]})
        key = tuple((m >> c) & 1 for c in surviving)
        if key in compressed_assignment_maxima:
            assert compressed_assignment_maxima[key] == maximum
        compressed_assignment_maxima[key] = maximum
        compressed_assignment_counts[key] = compressed_assignment_counts.get(key, 0) + 1
    assert len(compressed_assignment_maxima) == 2**len(surviving)
    assert set(compressed_assignment_counts.values()) == {2**len(absent)}
    full_sum = sum(item["maximum"] for item in maxima)
    score = Fraction(full_sum, 64)
    active_score = Fraction(sum(compressed_assignment_maxima.values()), 2**len(surviving))
    assert score == active_score
    assert full_sum == printed_sums[column]
    column_sums.append(full_sum)
    output_domains.append({"domain": z, "frequencies": frequencies,
                           "surviving_classes": surviving, "absent_classes": absent,
                           "actual_classes": local_classes,
                           "class_count": len(surviving), "states": maxima,
                           "sum_maxima": full_sum, "score": str(score), **local_data})

expected_scores = [Fraction(5), Fraction(79,16), Fraction(161,32), Fraction(161,32),
                   Fraction(161,32), Fraction(5), Fraction(161,32), Fraction(79,16),
                   Fraction(5), Fraction(79,16), Fraction(161,32), Fraction(5),
                   Fraction(5), Fraction(161,32), Fraction(5)]
actual_scores = [Fraction(n,64) for n in column_sums[:15]]
assert actual_scores == expected_scores
assert all(s != Fraction(81,16) for s in actual_scores)
assert sum(actual_scores) == 75
assert sum(actual_scores) - Fraction(2397,32) == Fraction(3,32)
assert sum(Fraction(161,32)-s for s in actual_scores) == Fraction(15,32)
assert Fraction(9,16) - Fraction(15,32) == Fraction(3,32)
assert Fraction(column_sums[15],64) == Fraction(335,32)
assert Fraction(171,16) - Fraction(335,32) == Fraction(7,32)
assert rows_checked == 16384
assert all(row is not None for maxima_row in observed_maxima for row in maxima_row)
# Exact incidence is checked on every original state and row, without asserting
# that independently maximized local scores have a common maximizer.
for a in range(1,16):
    assert sum(a in frequencies for _, frequencies in domains[:15]) == 7
for m in range(64):
    for x in range(16):
        assert sum(d["states"][m]["scores"][x] for d in output_domains[:15]) == 7*output_domains[15]["states"][m]["scores"][x]

summary = {
    "verdict": "PASS", "inputs_sha256": INPUTS,
    "global_classes": classes, "all_separated": True,
    "original_token_count": 30, "original_global_assignments": 64,
    "domains": 16, "original_rows_per_state": 16,
    "direct_token_score_evaluations": rows_checked,
    "printed_maximum_entries_checked": 1024,
    "catalog_cardinality": len(catalog), "gl3_cardinality": len(gl3),
    "template_allowed_q_counts": allowed_q_counts,
    "local_bases_checked": 15*168, "catalog_membership_hits": 0,
    "column_sums": column_sums,
    "local_scores": list(map(str, actual_scores)), "local_sum": "75",
    "auxiliary_bound_excess": "3/32", "local_deficit": "15/32",
    "deficit_threshold_shortfall": "3/32", "global_score": "335/32",
    "global_target_margin_below": "7/32",
}
(OUT / "hostile_summary_v1.json").write_text(json.dumps(summary, indent=2) + "\n")
(OUT / "hostile_all_scores_v1.json").write_text(json.dumps(output_domains, indent=2) + "\n")
with (OUT / "hostile_all_scores_v1.tsv").open("w") as handle:
    handle.write("domain\tstate\trow\tscore\n")
    for entry in all_scores:
        handle.write("\t".join(map(str, entry)) + "\n")
with (OUT / "hostile_maxima_v1.tsv").open("w") as handle:
    handle.write("state\t" + "\t".join(map(str, list(range(1,16)) + ["Global"])) + "\n")
    for m, row in enumerate(observed_maxima):
        handle.write("\t".join(map(str, [m] + row)) + "\n")
    handle.write("Sum\t" + "\t".join(map(str, column_sums)) + "\n")
print(json.dumps(summary, indent=2))
