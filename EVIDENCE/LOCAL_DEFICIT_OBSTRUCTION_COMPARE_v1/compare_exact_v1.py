#!/usr/bin/env python3
"""Exact, bounded comparison of the frozen singleton finite certificates.

Do not execute before parent source review and registration. This comparator
does not import or execute reconstruction code and reads only the listed inputs.
"""
import hashlib
import json
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
OUT = Path(__file__).resolve().parent
INPUTS = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md": "4362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f",
    "CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md": "a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa",
    "CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/PREAUDIT_BRIEF_v1.md": "c912ba2448b7a1099b54d50e68d9977d0427c3382ddb3e3358b74054bec75deb",
    "AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v2.md": "614fbe5d285140eff78c4a5f8b2c15d02de4692d3c9f49aeb77719fdc3700c3f",
    "AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/COMPARISON_INPUT_MANIFEST_v1.md": "cf6593faf5e3374b434760b67e8c3727c18fb1bf605e9968d173ea474a4ed0dc",
    "AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md": "6fcf95c701c92001c76db5ace1ec9e19cffef6d2b6211541b6e0fb0593281263",
    "AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_CHANGE_AND_FREEZE_v1.md": "e803a90c7dfa48abbb3baff87d236bc7577713c894089399b4a6848333263101",
    "AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_ARTIFACTS_SHA256_v1.txt": "d873f187313f9fe012de35738c53f97b07d1ce88021a391b7432bd3655d5f515",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruct_direct_v2.py": "e1da83957893a04981285561c226fc99861259dee65441351f4617250e6b1116",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/run_reconstruct_v2.py": "aaa53770fe091530052e83c15f2c1630aa4380845ec1b857732da4c21e424f15",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/RUN_PLAN_v2.md": "50209525c715912c709ac2b7730b876a34b8115108e8a73f8d38be1f2f0a49df",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_rows_v2.json": "a81908e284a42d9787fc47a64d62aa0ee9e6d64bcd772424aea2000ccd247197",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_maxima_table_v2.md": "2a84bfc2fa4671ac576a252759d19b7f035be53138756a60172610e06114d9c7",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_run_v2.log": "70f44fffddb2437aaf0506e43fb1ffa7d0d53796741a484baf04904ff316b645",
    "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_execution_v2.json": "4d0996d81fe84871ec51fdd0e301a1a555295325c0ad39c41c76dd02d0b65bde",
}
PAIRS = ((0, 5), (4, 2), (1, 2), (1, 5), (1, 0),
         (1, 5), (4, 5), (0, 4), (0, 1), (0, 2),
         (5, 3), (4, 3), (1, 3), (2, 3), (0, 5))
EXPECTED_LOCAL_NUMERATORS = [320, 316, 322, 322, 322, 320, 322,
                             316, 320, 316, 322, 320, 320, 322, 320]


def need(condition, message):
    if not condition:
        raise ValueError(message)


def dot(a, x):
    """Coordinate definition, independent of reconstruction's bin/count code."""
    return sum(((a >> k) & 1) * ((x >> k) & 1) for k in range(4)) % 2


def recurrence_states(frequencies):
    """Candidate's class-weight recurrence, not reconstructed token iteration."""
    weights = [[0] * 16 for _ in range(6)]
    for a in frequencies:
        left, right = PAIRS[a - 1]
        for x in range(16):
            value = dot(a, x)
            weights[left][x] += value
            weights[right][x] += 1 - value
    score = [[0] * 16]
    for e in range(1, 64):
        bit = e & -e
        c = bit.bit_length() - 1
        previous = e - bit
        need(0 <= previous < e, "Recurrence must refer to an earlier mask")
        score.append([score[previous][x] + weights[c][x] for x in range(16)])
    return [{"e": e, "rows_x_0_through_15": score[e], "maximum": max(score[e])}
            for e in range(64)]


def table(text, first_header):
    """Read one identified complete Markdown table, without scanning other tables."""
    lines = text.splitlines()
    starts = [i for i, line in enumerate(lines) if line.startswith(first_header)]
    need(len(starts) == 1, "Expected one table header: " + first_header)
    start = starts[0]
    need(set(lines[start + 1]) <= set("|-: "), "Malformed table separator")
    rows = []
    for line in lines[start + 2:]:
        if not line.startswith("|"):
            break
        need(line.endswith("|"), "Malformed table end")
        rows.append([cell.strip() for cell in line.split("|")[1:-1]])
    return rows


def main():
    texts = {}
    for relative, expected_hash in INPUTS.items():
        raw = (ROOT / relative).read_bytes()
        need(hashlib.sha256(raw).hexdigest() == expected_hash, "Input byte mismatch: " + relative)
        texts[relative] = raw.decode("utf-8")

    candidate = texts["CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md"]
    reconstruction = texts["AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v2.md"]
    prefix = "EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/"
    stored = json.loads(texts[prefix + "reconstruction_rows_v2.json"])

    classes = sorted({c for pair in PAIRS for c in pair})
    need(classes == list(range(6)), "Exactly six nonempty classes")
    need(all(left != right for left, right in PAIRS), "All separation")
    endpoint_rows = table(candidate, "| a | c(a,0) | c(a,1) |")
    need(endpoint_rows == [[str(a), str(pair[0]), str(pair[1])]
                          for a, pair in enumerate(PAIRS, 1)], "Candidate endpoint table")

    local = []
    for z in range(1, 16):
        frequencies = [a for a in range(1, 16) if dot(a, z) == 0]
        need(len(frequencies) == 7, "Seven nonzero frequencies per plane")
        surviving = sorted({c for a in frequencies for c in PAIRS[a - 1]})
        states = recurrence_states(frequencies)
        for state in states:
            rows = state["rows_x_0_through_15"]
            need(all(rows[x] == rows[x ^ z] for x in range(16)), "Full duplicated local row domain")
        total = sum(state["maximum"] for state in states)
        local.append({
            "z": z, "frequencies": frequencies, "surviving_global_classes": surviving,
            "restricted_tokens_a_b_c": [[a, b, PAIRS[a - 1][b]] for a in frequencies for b in range(2)],
            "states": states, "sum_of_64_maxima": total, "score": str(Fraction(total, 64)),
        })

    global_states = recurrence_states(range(1, 16))
    global_total = sum(state["maximum"] for state in global_states)
    scores = [Fraction(item["sum_of_64_maxima"], 64) for item in local]
    local_sum = sum(scores)
    deficit = sum(Fraction(161, 32) - score for score in scores)
    global_score = Fraction(global_total, 64)
    expected_payload = {
        "method": "Literal token summation, all 64 global assignments, all 16 original rows",
        "assignment_convention": "e_c = floor(e / 2**c) modulo 2, c=0,...,5",
        "pairs_a_1_through_15": [list(pair) for pair in PAIRS],
        "all_separated": True, "global_class_labels": classes,
        "global_states": global_states, "global_sum_of_64_maxima": global_total,
        "global_score": str(global_score), "local": local,
        "local_score_sum": str(local_sum), "total_local_deficit_from_161_over_32": str(deficit),
    }
    # Compare the entire JSON structure, including data types, ordering of lists,
    # every token, every state and row score, all maxima and exact rational fields.
    need(json.dumps(stored, sort_keys=True) == json.dumps(expected_payload, sort_keys=True),
         "Full reconstruction JSON differs from independently computed recurrence")

    expected_table = []
    for e in range(64):
        values = [item["states"][e]["maximum"] for item in local] + [global_states[e]["maximum"]]
        expected_table.append([str(e)] + [str(value) for value in values])
    totals = [item["sum_of_64_maxima"] for item in local] + [global_total]
    expected_table.append(["Sum"] + [str(total) for total in totals])
    need(table(candidate, "| m | 1 | 2 |") == expected_table, "Every candidate maximum and column total")
    need(table(reconstruction, "| e | M_1 | M_2 |") == expected_table,
         "Every reconstruction maximum and column total")
    need(table(texts[prefix + "reconstruction_maxima_table_v2.md"], "| e | M_1 | M_2 |") == expected_table,
         "Every standalone maximum and column total")
    expected_frequency_rows = [[str(item["z"]), ",".join(map(str, item["frequencies"]))] for item in local]
    need(table(candidate, "| z | F_z |") == expected_frequency_rows, "Every candidate frequency set")
    expected_restriction_rows = [
        [str(item["z"]), ",".join(map(str, item["frequencies"])),
         ",".join(map(str, item["surviving_global_classes"])),
         str(item["sum_of_64_maxima"]), item["score"]] for item in local
    ]
    need(table(reconstruction, "| z | Nonzero frequencies in H_z |") == expected_restriction_rows,
         "Every reconstruction restriction, surviving class list and score")

    need(totals[:-1] == EXPECTED_LOCAL_NUMERATORS, "Contract local-score vector")
    need(global_total == 670 and global_score == Fraction(335, 32), "Contract global score")
    need(all(score != Fraction(81, 16) for score in scores), "All fifteen restrictions nonsharp")
    need(local_sum == 75 and local_sum - Fraction(2397, 32) == Fraction(3, 32), "Auxiliary excess")
    need(deficit == Fraction(15, 32) and Fraction(9, 16) - deficit == Fraction(3, 32), "Deficit shortfall")
    need(Fraction(171, 16) - global_score == Fraction(7, 32), "Original-target margin")

    receipt = json.loads(texts[prefix + "reconstruction_execution_v2.json"])
    need(receipt["source_sha256"] == INPUTS[prefix + "reconstruct_direct_v2.py"], "Reconstruction source receipt")
    need(receipt["runner_sha256"] == INPUTS[prefix + "run_reconstruct_v2.py"], "Reconstruction runner receipt")
    need(receipt["plan_sha256"] == INPUTS[prefix + "RUN_PLAN_v2.md"], "Reconstruction plan receipt")
    need(receipt["exit_code"] == 0 and receipt["timed_out"] is False and receipt["timeout_seconds"] == 20,
         "Successful bounded reconstruction execution receipt")

    result = {
        "scope": "Candidate LOCAL_DEFICIT_OBSTRUCTION v1 versus corrected reconstruction argument v2",
        "result": "all exact finite-certificate checks passed",
        "status_authority": "Computational comparison evidence only; no promotion or outside-family label",
        "input_sha256": INPUTS,
        "method": "Independently implemented class-weight recurrence with coordinate dot products",
        "row_scores_checked": 16384,
        "maxima_checked_per_table": 1024,
        "complete_maxima_tables_checked": 3,
        "state_count_per_domain": 64,
        "original_rows_per_state": 16,
        "local_domain_count": 15,
        "global_domain_count": 1,
        "restricted_tokens_checked": 210,
        "local_maximum_sums": totals[:-1],
        "global_maximum_sum": global_total,
        "local_scores": [str(score) for score in scores],
        "local_score_sum": str(local_sum),
        "auxiliary_excess": str(local_sum - Fraction(2397, 32)),
        "total_deficit": str(deficit),
        "deficit_shortfall": str(Fraction(9, 16) - deficit),
        "global_score": str(global_score),
        "margin_below_original_threshold": str(Fraction(171, 16) - global_score),
    }
    with (OUT / "comparison_exact_v1.json").open("x") as handle:
        handle.write(json.dumps(result, indent=2) + "\n")
    print("All 16 input byte bindings matched.")
    print("All 16,384 reconstruction row scores and all 210 restricted tokens matched the recurrence.")
    print("All 1,024 maxima and 16 sums matched in each of three complete tables.")
    print("All fixed endpoint, frequency, surviving-class, sharpness and rational claims matched.")
    print("Local sums:", ", ".join(map(str, totals[:-1])))
    print("Global maximum sum:", global_total)
    print("No candidate or reconstruction program was imported or executed.")


if __name__ == "__main__":
    main()
