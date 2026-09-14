"""Registered-run interface for the self-contained W3 extension certificate.

This file must not be executed until root reads/registers the exact source,
runner, plan, mode, output directory and bounds. No mathematical stdin is used.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import math
from pathlib import Path
import resource
import subprocess
import sys
import time
import traceback

BASE = Path(__file__).resolve().parent
SOURCE = BASE / "W3_nine_seed_extension_v1.cpp"
PLAN = BASE / "W3_nine_seed_execution_plan_v1.md"
NAMES = ["M1", "M2", "M3", "M4", "M5", "M6", "N3", "N7", "U"]
R = dict(zip(NAMES, [5, 5, 5, 5, 5, 5, 6, 6, 7]))

def digest(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()

def child_limits() -> None:
    # Source uses < 128 MiB payload. Reserve room for compiler/runtime libraries.
    resource.setrlimit(resource.RLIMIT_FSIZE, (128 * 1024**2, 128 * 1024**2))
    # macOS address-space limits are not reliably enforced: wall/time and exact
    # array-domain bounds remain mandatory, not inferred from this OS setting.
    try:
        resource.setrlimit(resource.RLIMIT_AS, (2 * 1024**3, 2 * 1024**3))
    except (ValueError, OSError):
        pass

def by_recurrence(r: int, m: int) -> list[int]:
    vector = [0] * 24
    vector[r] = 1
    for _ in range(m):
        following = [0] * 24
        for used, count in enumerate(vector):
            if not count:
                continue
            following[used] += count * used * (used - 1)
            if used + 1 < 24:
                following[used + 1] += count * 2 * used
            if used + 2 < 24:
                following[used + 2] += count
        vector = following
    return vector

def by_chromatic(r: int, c: int) -> int:
    numerator = 0
    for q in range(c + 1):
        falling = math.prod(range(q - r + 1, q + 1)) if q >= r else 0
        numerator += (-1) ** (c-q) * math.comb(c, q) * falling * (q * (q-1)) ** 8
    denominator = math.factorial(c)
    assert numerator >= 0 and numerator % denominator == 0
    return numerator // denominator

def reconcile(path: Path, mode: str, returncode: int) -> dict:
    minimum = 10 if mode in {"high", "high_pilot"} else 0
    records = [json.loads(line) for line in path.read_text().splitlines()]
    assert records and records[-1]["event"] == "end", "missing exact EOF record"
    assert sum(x["event"] == "end" for x in records) == 1
    assert not any(x["event"] in {"error", "fatal"} for x in records)
    geometry = [x for x in records if x["event"] == "geometry"]
    assert len(geometry) == 1
    assert geometry[0]["patterns"] == 3**15 == 14348907
    assert geometry[0]["row_cases"] == 16 * 3**15 == 229582512
    kinds = {kind: [x for x in records if x["event"] == kind] for kind in ["seed", "result", "residual"]}
    for group in kinds.values():
        assert len(group) == 9 and sorted(x["name"] for x in group) == sorted(NAMES)
    source_seeds = {x["name"]: x for x in kinds["seed"]}
    results = {x["name"]: x for x in kinds["result"]}
    residuals = {x["name"]: x for x in kinds["residual"]}
    independent, raw_costs = {}, {}
    for r in [5, 6, 7]:
        vector = by_recurrence(r, 8)
        chromatic = [by_chromatic(r, c) for c in range(24)]
        assert vector == chromatic, "recurrence/chromatic discrepancy"
        independent[r] = vector
        prefix_vectors = [by_recurrence(r, j) for j in range(9)]
        lookups = sum(v[c] * 2 ** (c-1) for v in prefix_vectors for c in range(1, 24))
        raw_costs[r] = {
            "raw_leaves": str(sum(vector)),
            "raw_nodes_by_depth": [str(sum(v)) for v in prefix_vectors],
            "unpruned_pair_lookups": str(lookups),
            "unpruned_update_upper_bound": str(3 * lookups),
            "totals_by_final_class": list(map(str, vector)),
            "feasible_high_class_raw_nodes_by_depth": [str(sum(count for c, count in enumerate(v) if c+2*(8-j)>=10)) for j, v in enumerate(prefix_vectors)],
        }
    aggregate = {key: [0] * 24 for key in ["safe", "unsafe", "pending", "total"]}
    complete = 0
    all_residuals = []
    for name in NAMES:
        result, seed, residual = results[name], source_seeds[name], residuals[name]
        r = R[name]
        assert seed["r"] == result["r"] == r
        assert seed["loss_sum"] == (7 if r == 5 else 14 if r == 6 else 30)
        assert 4 * (seed["score_sum"] + seed["loss_sum"]) == 21 * 2**r
        assert len(seed["literal"]) == 14 and len(seed["renaming"]) == 7
        assert result["nodes"] == sum(result["depth_nodes"]) == sum(result["class_nodes"])
        assert len(result["depth_nodes"]) == len(result["depth_safe"]) == len(result["depth_equal"]) == 9
        assert len(result["class_nodes"]) == 24
        assert all(0 <= e <= s <= v for e, s, v in zip(result["depth_equal"], result["depth_safe"], result["depth_nodes"]))
        assert result["max_classes"] <= r + 16 <= 23
        if result["nodes"]:
            assert result["max_pair_states"] == 2 ** (result["max_classes"]-1)
        values = {key: list(map(int, result[key])) for key in aggregate}
        assert all(len(v) == 24 for v in values.values())
        assert result["min_final_classes"] == minimum
        assert values["total"] == [value if c >= minimum else 0 for c, value in enumerate(independent[r])]
        for c in range(24):
            assert all(values[key][c] >= 0 for key in values)
            assert values["safe"][c] + values["unsafe"][c] + values["pending"][c] == values["total"][c]
            for key in aggregate:
                aggregate[key][c] += values[key][c]
        if result["status"] == "complete":
            complete += 1
            assert not any(values["pending"])
        else:
            assert result["status"] in {"node_cap", "lookup_cap", "update_cap", "wall_clock_cap"}
            assert any(values["pending"])
        if any(values["unsafe"]):
            assert residual["scope"] == ("smallest_in_seed" if result["status"] == "complete" else "smallest_observed_only")
            relation = residual["relation"]
            assert len(relation) == 30
            assert max(relation) + 1 == residual["classes"]
            assert set(relation) == set(range(residual["classes"]))
            assert all(relation[2*a] != relation[2*a+1] for a in range(15))
            assert 16 * residual["loss_sum"] < 9 * 2 ** residual["classes"]
            assert 4 * (residual["score_sum"] + residual["loss_sum"]) == 45 * 2 ** residual["classes"]
            assert len(residual["locals"]) == 15
            assert [x["normal"] for x in residual["locals"]] == list(range(1, 16))
            assert residual["sharp_count"] == sum(16*x["score_sum"] == 81*2**x["classes"] for x in residual["locals"])
            all_residuals.append(residual)
        else:
            assert residual["scope"] == ("no_residual_terminal" if result["status"] == "complete" else "none_observed_in_incomplete_search")
    end = records[-1]
    assert end["mode"] == mode and end["errors"] == 0 and end["completed_seeds"] == complete
    assert returncode == (0 if complete == 9 else 2)
    smallest = min(all_residuals, key=lambda x: (x["relation"], NAMES.index(x["name"]))) if all_residuals else None
    verdict = (("NINE_FIXED_SEED_C_GE_10_CERTIFICATE_COMPLETE" if minimum else "NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE") if complete == 9 and not any(aggregate["unsafe"])
               else "COMPLETE_WITH_EXACT_RESIDUALS" if complete == 9
               else "INCOMPLETE_PILOT" if mode in {"pilot", "high_pilot"} else "INCOMPLETE_FULL_ATTEMPT")
    return {"verdict": verdict, "completed_seeds": complete, "geometry": geometry[0],
            "raw_costs": raw_costs, "results": [results[n] for n in NAMES],
            "aggregate": {k: list(map(str, v)) for k, v in aggregate.items()},
            "smallest_residual": smallest,
            "smallest_residual_scope": "global_minimum" if complete == 9 else "observed_only",
            "minimum_final_classes": minimum,
            "fixed_seed_classes_below_10": "not_covered" if minimum else "included",
            "all_low_local_branch": "unresolved", "status": "self-audited", "cross_family_review": False}

def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--mode", choices=["pilot", "full", "high_pilot", "high"], required=True)
    args = parser.parse_args()
    run = BASE / f"W3_nine_seed_{args.mode}_v1"
    run.mkdir(exist_ok=False)
    certificate = {"mode": args.mode, "started_unix": time.time(), "status": "started",
                   "inputs": {p.name: digest(p) for p in [SOURCE, Path(__file__).resolve(), PLAN]},
                   "math_stdin": "DEVNULL", "compile_timeout_seconds": 120,
                   "math_timeout_seconds": 120 if args.mode in {"pilot", "high_pilot"} else 1560,
                   "output_directory": str(run), "promotion": False}
    binary = run / "extension"
    command = ["/usr/bin/xcrun", "--sdk", "macosx", "clang++", "-std=c++17", "-O3", "-pthread", str(SOURCE), "-o", str(binary)]
    certificate["compile_command"] = command
    try:
        with (run / "compile.log").open("wb") as log:
            compile_result = subprocess.run(command, stdin=subprocess.DEVNULL, stdout=log, stderr=subprocess.STDOUT, timeout=120)
        certificate["compile_returncode"] = compile_result.returncode
        assert compile_result.returncode == 0, "compile_failed"
        certificate["binary_sha256"] = digest(binary)
        math_command = [str(binary), args.mode]
        certificate["math_command"] = math_command
        start = time.monotonic()
        with (run / "output.jsonl").open("wb") as out, (run / "math.log").open("wb") as log:
            result = subprocess.run(math_command, stdin=subprocess.DEVNULL, stdout=out, stderr=log,
                                    timeout=certificate["math_timeout_seconds"], preexec_fn=child_limits)
        certificate["math_elapsed_seconds"] = time.monotonic() - start
        certificate["math_returncode"] = result.returncode
        summary = reconcile(run / "output.jsonl", args.mode, result.returncode)
        (run / "summary.json").write_text(json.dumps(summary, indent=2) + "\n")
        certificate["status"] = summary["verdict"]
    except BaseException as exc:
        certificate["status"] = "FAILED_OR_INCONCLUSIVE"
        certificate["exception"] = repr(exc)
        (run / "runner_error.log").write_text(traceback.format_exc())
    finally:
        certificate["finished_unix"] = time.time()
        certificate["outputs"] = {p.name: digest(p) for p in sorted(run.iterdir()) if p.is_file() and p.name != "certificate.json"}
        (run / "certificate.json").write_text(json.dumps(certificate, indent=2) + "\n")
        print(json.dumps({"status": certificate["status"], "run_directory": str(run)}), flush=True)
    return 0 if certificate["status"] in {"NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE", "NINE_FIXED_SEED_C_GE_10_CERTIFICATE_COMPLETE", "COMPLETE_WITH_EXACT_RESIDUALS", "INCOMPLETE_PILOT", "INCOMPLETE_FULL_ATTEMPT"} else 1

if __name__ == "__main__":
    sys.exit(main())
