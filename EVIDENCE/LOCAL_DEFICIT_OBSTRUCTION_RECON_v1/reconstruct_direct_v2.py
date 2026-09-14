#!/usr/bin/env python3
"""Independent literal enumeration for the one fixed six-class partition.

No external mathematical files are read. Every e and every original x is kept.
Execution requires the parent agent's prior review and registration.
"""
import json
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
AUDIT = ROOT / "AUDITS" / "LOCAL_DEFICIT_OBSTRUCTION_v1"
PAIRS = ((0, 5), (4, 2), (1, 2), (1, 5), (1, 0),
         (1, 5), (4, 5), (0, 4), (0, 1), (0, 2),
         (5, 3), (4, 3), (1, 3), (2, 3), (0, 5))
EXPECTED = (Fraction(5), Fraction(79, 16), Fraction(161, 32),
            Fraction(161, 32), Fraction(161, 32), Fraction(5),
            Fraction(161, 32), Fraction(79, 16), Fraction(5),
            Fraction(79, 16), Fraction(161, 32), Fraction(5),
            Fraction(5), Fraction(161, 32), Fraction(5))


def parity(n):
    return bin(n).count("1") % 2


def score_rows(e, frequencies):
    """Return all sixteen literal row scores, including x=0."""
    rows = []
    for x in range(16):
        score = 0
        for a in frequencies:
            for b in range(2):
                c = PAIRS[a - 1][b]
                bit = (e >> c) & 1
                affine_value = (parity(a & x) + b) % 2
                score += bit * affine_value
        rows.append(score)
    return rows


def main():
    classes = sorted({c for pair in PAIRS for c in pair})
    separated = all(pair[0] != pair[1] for pair in PAIRS)
    assert classes == list(range(6)) and separated
    hyperplanes = {
        z: [a for a in range(1, 16) if parity(a & z) == 0]
        for z in range(1, 16)
    }
    assert all(len(freqs) == 7 for freqs in hyperplanes.values())

    local_data = []
    for z in range(1, 16):
        freqs = hyperplanes[z]
        surviving = sorted({PAIRS[a - 1][b] for a in freqs for b in range(2)})
        states = []
        for e in range(64):
            rows = score_rows(e, freqs)
            # The duplicated x and x+z rows certify use of the full row domain.
            assert all(rows[x] == rows[x ^ z] for x in range(16))
            states.append({"e": e, "rows_x_0_through_15": rows, "maximum": max(rows)})
        total = sum(state["maximum"] for state in states)
        local_data.append({
            "z": z, "frequencies": freqs, "surviving_global_classes": surviving,
            "restricted_tokens_a_b_c": [[a, b, PAIRS[a - 1][b]] for a in freqs for b in range(2)],
            "states": states, "sum_of_64_maxima": total, "score": str(Fraction(total, 64))
        })

    global_states = []
    for e in range(64):
        rows = score_rows(e, range(1, 16))
        global_states.append({"e": e, "rows_x_0_through_15": rows, "maximum": max(rows)})
    global_total = sum(state["maximum"] for state in global_states)
    computed_scores = tuple(Fraction(item["sum_of_64_maxima"], 64) for item in local_data)
    local_sum = sum(computed_scores)
    deficit = sum(Fraction(161, 32) - value for value in computed_scores)
    global_score = Fraction(global_total, 64)
    assert computed_scores == EXPECTED
    assert all(value != Fraction(81, 16) for value in computed_scores)
    assert local_sum == 75
    assert local_sum - Fraction(2397, 32) == Fraction(3, 32)
    assert deficit == Fraction(15, 32)
    assert Fraction(9, 16) - deficit == Fraction(3, 32)
    assert global_score == Fraction(335, 32)
    assert Fraction(171, 16) - global_score == Fraction(7, 32)

    payload = {
        "method": "Literal token summation, all 64 global assignments, all 16 original rows",
        "assignment_convention": "e_c = floor(e / 2**c) modulo 2, c=0,...,5",
        "pairs_a_1_through_15": PAIRS,
        "all_separated": separated, "global_class_labels": classes,
        "global_states": global_states, "global_sum_of_64_maxima": global_total,
        "global_score": str(global_score), "local": local_data,
        "local_score_sum": str(local_sum), "total_local_deficit_from_161_over_32": str(deficit)
    }
    (OUT / "reconstruction_rows_v2.json").write_text(json.dumps(payload, indent=2) + "\n")

    table = ["| e | " + " | ".join("M_" + str(z) for z in range(1, 16)) + " | G |",
             "|---|" + "---|" * 16]
    for e in range(64):
        values = [item["states"][e]["maximum"] for item in local_data]
        values.append(global_states[e]["maximum"])
        table.append("| " + str(e) + " | " + " | ".join(map(str, values)) + " |")
    sums = [item["sum_of_64_maxima"] for item in local_data] + [global_total]
    table.append("| Sum | " + " | ".join(map(str, sums)) + " |")
    table_text = "\n".join(table)
    (OUT / "reconstruction_maxima_table_v2.md").write_text(table_text + "\n")

    restrictions = ["| z | Nonzero frequencies in H_z | Surviving original classes | Sum of 64 maxima | A_3 |",
                    "|---|---|---|---|---|"]
    for item in local_data:
        restrictions.append("| " + str(item["z"]) + " | " +
                            ",".join(map(str, item["frequencies"])) + " | " +
                            ",".join(map(str, item["surviving_global_classes"])) + " | " +
                            str(item["sum_of_64_maxima"]) + " | " + item["score"] + " |")
    restrictions_text = "\n".join(restrictions)

    proof = r"""# Independent reconstruction — LOCAL_DEFICIT_OBSTRUCTION v1

Status: **candidate**. This is an independent reconstruction of the fixed claim contract, not a verdict on the unseen candidate proof. The reconstructing agent used only the inputs recorded in `RECONSTRUCTION_INPUT_MANIFEST_v1.md`, authored its own direct enumerator and runner, and executed them only after parent review and registration. No mathematical dependency was promoted or assumed. Same-family reconstruction does not establish the separately reserved independently audited label. Later audit stages and comparison remain root's responsibility; this artifact does not preempt them.

## Exact partition and hypotheses

For a=1,...,15 the ordered class pairs are

`(05,42,12,15,10,15,45,04,01,02,53,43,13,23,05)`.

Thus the thirty distinct tokens are assigned exactly once. Every pair has different entries, proving all separation. Every class 0,...,5 occurs and no other label occurs: at a=1 classes 0 and 5 occur, at a=2 classes 4 and 2 occur, at a=3 class 1 occurs, and at a=11 class 3 occurs. Hence the partition has exactly six nonempty classes. Original class labels are preserved throughout.

Put p(t)=parity of the set bits of t. For integers e=0,...,63 set e_c to bit c of e, using c=0,...,5. These are exactly the 64 assignments to the six independent fair global bits. For x=0,...,15 define the integer

    S_F(e,x) = sum over a in F and b in {0,1}
               e_(c(a,b)) * ((p(a & x)+b) modulo 2).

This is the literal token score from S-0001. Set G(e)=max over all sixteen x of S_{1,...,15}(e,x). For z=1,...,15 let F_z={a in {1,...,15}:p(a & z)=0}, and set M_z(e)=max over all sixteen x of S_{F_z}(e,x). Neither complementary tokens nor correlated local appearances are assigned new random bits.

## Why the local computation is exactly A_3

For nonzero z the map a -> a dot z is a nonzero linear functional on F_2^4, so its kernel H_z has dimension three and exactly seven nonzero frequencies. The dot product on F_2^4 is nondegenerate: a nonzero vector has a coordinate whose dot product with the corresponding coordinate vector is 1. Therefore the annihilator of H_z has dimension one and equals the span of z. Consequently x -> (a -> a dot x on H_z) has kernel {0,z}, rank three, and surjects onto all eight linear functionals on H_z. The sixteen original x rows include every local row exactly twice, with x and x xor z producing the same row. In particular x=0 is retained. Maximizing over these sixteen rows is exactly the required rank-three maximum under any linear identification.

If C_z original classes survive in H_z, each assignment to those classes occurs 2^(6-C_z) times among e=0,...,63. A score is independent of the absent bits. Thus

    A_3(pi|H_z) = (1/64) * sum_(e=0)^63 M_z(e),
    A_4(pi)     = (1/64) * sum_(e=0)^63 G(e).

This uses the original global bits; it asserts no independence between different restrictions. Intersecting each class with the listed frequencies is precisely the prescribed restriction, deleting only empty intersections. The following table explicitly lists every frequency set and the surviving original classes.

__RESTRICTIONS__

## Complete finite calculation

The following table lists every M_z(e) and G(e), in increasing order of e. Column z means the actual H_z, not a relabelled class configuration. Each entry is obtained by the displayed literal sum and a maximum over all sixteen rows. The accompanying `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_rows_v2.json` records all sixteen row scores behind every entry, including the zero row, as well as every restricted token triple (a,b,c). The independent source `reconstruct_direct_v2.py` implements the sum directly, without a recurrence, optimization, lookup table, class merging, row omission, or imported mathematical evidence.

__TABLE__

For completeness the entire numerical algorithm is: for every e from 0 through 63, for every x from 0 through 15, and for every allowed a and both b values, add bit c(a,b) of e exactly when (p(a & x)+b) modulo 2 is 1; then take the largest of the sixteen sums. The frequency condition p(a & z)=0 is applied only in the local columns. This fully specifies each integer in the table by at most thirty additions; it covers all finite states without a symmetry reduction. The last line is the sum of the 64 entries in each column.

## Rational consequences and exact scope

Dividing the fifteen local column sums by 64 gives exactly

    (5,79/16,161/32,161/32,161/32,5,161/32,
     79/16,5,79/16,161/32,5,5,161/32,5).

There are six entries 5=160/32, three entries 79/16=158/32, and six entries 161/32. Each differs from 81/16=162/32. The stipulated definition of sharpness therefore proves that all fifteen actual restrictions are nonsharp, without any use of the sharp catalog or of a rank-three gap theorem.

The local sum is

    6*(160/32) + 3*(158/32) + 6*(161/32)
      = 2400/32 = 75 = 2397/32 + 3/32.

Equivalently, its total deficit from 161/32 is

    15*(161/32) - 75 = 15/32 = 9/16 - 3/32.

Thus this all-separated none-sharp partition contradicts the stated universal auxiliary local-sum upper bound 2397/32 (and its equivalent deficit lower bound 9/16). This conclusion concerns that auxiliary assertion alone.

The global column sums to 670, so

    A_4(pi) = 670/64 = 335/32 = 171/16 - 7/32.

Its global score is strictly below the S-0001 threshold. Consequently this partition is not a counterexample to S-0001. No assertion is made about minimality of six classes, maximality of the local sum, uniqueness, classification of partitions, closure of a route, or a global upper bound for other partitions.

## Reproduction and provenance

The independent source, runner and pre-execution plan are `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruct_direct_v2.py`, `run_reconstruct_v2.py`, and `RUN_PLAN_v2.md`. The runner saves `reconstruction_run_v2.log` and `reconstruction_execution_v2.json`; its receipt binds source and plan hashes, timing, timeout and exit status. Version 1 source, runner and plan were preserved without execution; version 2 changes only the authoritative status to candidate and uses distinct evidence output names, following an administrative parent review. The mathematical enumeration is unchanged. The proof is based on the complete finite computation and the elementary domain and averaging arguments above. The candidate proof and its evidence remain unseen. No cross-family review is claimed.
"""
    proof = proof.replace("__RESTRICTIONS__", restrictions_text).replace("__TABLE__", table_text)
    (AUDIT / "RECONSTRUCTION_v1.md").write_text(proof)
    print("All 64 assignments and all 16 original rows evaluated for 15 restrictions and the global partition.")
    print("Local maximum sums:", ", ".join(str(item["sum_of_64_maxima"]) for item in local_data))
    print("Local scores:", ", ".join(map(str, computed_scores)))
    print("Local score sum:", local_sum)
    print("Total deficit from 161/32:", deficit)
    print("Global maximum sum:", global_total)
    print("Global score:", global_score)
    print("All fixed-contract assertions verified by direct integer summation.")


if __name__ == "__main__":
    main()
