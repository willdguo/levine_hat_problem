#!/usr/bin/env python3
"""Closed-input authentication, execution, and reconciliation for ZEROSHARP kill v3."""

from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import signal
import subprocess
import sys
import time


ROOT = Path("/Users/williamguo/Documents/codex/2026-08-21")
ROUTE = ROOT / "ROUTES/R-ZEROSHARP-COMP"
EVIDENCE = ROOT / "EVIDENCE/R-ZEROSHARP-COMP"
DIRECT = ROOT / "EVIDENCE/R-DIRECT-CERT"

MANIFEST_V3 = ROUTE / "kill_input_manifest_v3.md"
MANIFEST_V3_SHA = "91ab4f44aa970464f49d6fbc0b2f715d8b878e87f93e0186eda9187b2e111586"
MANIFEST_V2_SHA = "eb3d83ab8fa233db4084a5da17fa000a7f64ee926da6f2ddf37d4dbef11cf025"
INTERFACE_SHA = "78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c"
DOMAIN_SIZE = 65_766_991

EXPLICIT_V3 = {
    "STATEMENT.md": "003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7",
    "ROUTES/R-ZEROSHARP-COMP/novelty_check_v1.md": "470acfa320be76b950731ca9c754caf83531153dae1982c490a8313743c2cccb",
    "ROUTES/R-ZEROSHARP-COMP/failed_view_F-0012_v1.md": "8bc65bd89184e6a9bd8d3b4010e1aa7ad6ccd90648191b8ead1abf0e039b263b",
    "ROUTES/R-ZEROSHARP-COMP/audit_view_AC-0033_v1.md": "1910ae63301874eb70cf620d6f3ee4184be30c710c793a12e21e40f2fcf33ef7",
    "ROUTES/R-ZEROSHARP-COMP/kill_brief_v3.md": "ae4a090f3dbb65e6452e0f22f09e92d395eaa1f3d9d2b62fa0069c193bbf8c48",
    "ROUTES/R-ZEROSHARP-COMP/kill_input_manifest_v2.md": MANIFEST_V2_SHA,
    "ROUTES/R-ZEROSHARP-COMP/kill_deliverable_v2.md": "d322140967e844c67c77dbbd4736f8eed6b452b3c2ea4628839b9174c0be894b",
    "EVIDENCE/R-ZEROSHARP-COMP/kill_package_v2.out": "9a75284ce57291aefb8d739cd39f2a86c907fc531bb2613b96a73237319b019b",
}


def alarm(seconds: int) -> None:
    def handler(_signum: int, _frame: object) -> None:
        raise TimeoutError(f"internal timeout after {seconds} seconds")

    signal.signal(signal.SIGALRM, handler)
    signal.alarm(seconds)


def sha256(path: Path) -> str:
    result = hashlib.sha256()
    with path.open("rb") as handle:
        for block in iter(lambda: handle.read(1 << 20), b""):
            result.update(block)
    return result.hexdigest()


def safe_path(name: str) -> Path:
    relative = Path(name)
    if relative.is_absolute() or ".." in relative.parts or not relative.parts:
        raise RuntimeError(f"unsafe path: {name}")
    path = ROOT / relative
    if path.is_symlink() or not path.is_file():
        raise RuntimeError(f"missing, nonregular, or symlink path: {name}")
    try:
        path.resolve().relative_to(ROOT.resolve())
    except ValueError as error:
        raise RuntimeError(f"path escapes workspace: {name}") from error
    return path


def authenticate(records: dict[str, str], label: str) -> dict[str, object]:
    total = 0
    for name, expected in sorted(records.items()):
        if not re.fullmatch(r"[0-9a-f]{64}", expected):
            raise RuntimeError(f"malformed digest in {label}: {name}")
        path = safe_path(name)
        observed = sha256(path)
        if observed != expected:
            raise RuntimeError(
                f"digest mismatch in {label}: {name}: expected {expected}, observed {observed}"
            )
        total += path.stat().st_size
    return {"label": label, "files": len(records), "bytes": total}


def parse_hash_lines(name: str) -> dict[str, str]:
    path = safe_path(name)
    records: dict[str, str] = {}
    pattern = re.compile(r"^([0-9a-f]{64})  ([^\r\n]+)$")
    with path.open("r", encoding="utf-8", newline="") as handle:
        for number, raw in enumerate(handle, 1):
            line = raw.rstrip("\r\n")
            if not line:
                continue
            match = pattern.fullmatch(line)
            if match is None:
                raise RuntimeError(f"malformed hash record {name}:{number}")
            digest, target = match.groups()
            prior = records.get(target)
            if prior is not None and prior != digest:
                raise RuntimeError(f"conflicting duplicate hash: {target}")
            records[target] = digest
    if not records:
        raise RuntimeError(f"empty hash inventory: {name}")
    return records


def parse_package(name: str) -> dict[str, str]:
    path = safe_path(name)
    package = json.loads(path.read_text(encoding="utf-8"))
    passed = package.get("result") == "PASS" or package.get("passed") is True
    artifacts = package.get("artifacts")
    if not passed or not isinstance(artifacts, list) or package.get("artifact_count") != len(artifacts):
        raise RuntimeError(f"malformed or failed package: {name}")
    records: dict[str, str] = {}
    computed_bytes = 0
    for item in artifacts:
        if not isinstance(item, dict):
            raise RuntimeError(f"malformed package item: {name}")
        target = item.get("path")
        digest = item.get("sha256")
        size = item.get("bytes")
        if not isinstance(target, str) or not isinstance(digest, str):
            raise RuntimeError(f"malformed package fields: {name}")
        if target in records:
            if records[target] != digest:
                raise RuntimeError(f"conflicting package duplicate: {target}")
            raise RuntimeError(f"duplicate package target: {target}")
        records[target] = digest
        target_path = safe_path(target)
        if size is not None and size != target_path.stat().st_size:
            raise RuntimeError(f"package byte-count mismatch: {target}")
        computed_bytes += target_path.stat().st_size
    if "total_bytes" in package and package["total_bytes"] != computed_bytes:
        raise RuntimeError(f"package total-byte mismatch: {name}")
    return records


def quoted_includes(name: str) -> list[str]:
    path = safe_path(name)
    pattern = re.compile(r'^\s*#\s*include\s*"([^"]+)"')
    result: list[str] = []
    for line in path.read_text(encoding="utf-8").splitlines():
        match = pattern.match(line)
        if match:
            result.append(match.group(1))
    return result


def source_closure(records: dict[str, str], label: str) -> dict[str, object]:
    suffixes = (".c", ".cc", ".cpp", ".h", ".hpp")
    sources = sorted(name for name in records if name.endswith(suffixes))
    edges: list[dict[str, str]] = []
    for name in sources:
        source = safe_path(name)
        for include in quoted_includes(name):
            target_path = source.parent / include
            try:
                target = target_path.relative_to(ROOT).as_posix()
            except ValueError as error:
                raise RuntimeError(f"quoted include escapes workspace: {name} -> {include}") from error
            if target not in records:
                raise RuntimeError(f"unallowlisted quoted include: {name} -> {target}")
            if sha256(safe_path(target)) != records[target]:
                raise RuntimeError(f"quoted include digest mismatch: {target}")
            edges.append({"source": name, "target": target, "sha256": records[target]})
    return {"label": label, "sources": len(sources), "quoted_include_edges": edges}


def merge_record_sets(sets: list[tuple[str, dict[str, str]]]) -> dict[str, str]:
    merged: dict[str, str] = {}
    for label, records in sets:
        for name, digest in records.items():
            prior = merged.get(name)
            if prior is not None and prior != digest:
                raise RuntimeError(f"cross-inventory digest conflict for {name} in {label}")
            merged[name] = digest
    return merged


def write_json(path: Path, value: object) -> None:
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def write_log(path: Path, mode: str, status: str, started: float, command: str, details: str = "") -> None:
    text = (
        f"mode={mode}\nstatus={status}\nstdin=DEVNULL\n"
        f"elapsed_seconds={time.monotonic() - started:.6f}\ncommand={command}\n"
    )
    if details:
        text += details.rstrip("\n") + "\n"
    path.write_text(text, encoding="utf-8")


def auth_mode() -> int:
    started = time.monotonic()
    out_path = EVIDENCE / "kill_auth_closure_v3.out"
    cert_path = EVIDENCE / "kill_auth_closure_v3.cert"
    log_path = EVIDENCE / "kill_auth_closure_v3.log"
    command = "python3 EVIDENCE/R-ZEROSHARP-COMP/kill_check_v3.py auth"
    try:
        alarm(180)
        if sha256(MANIFEST_V3) != MANIFEST_V3_SHA:
            raise RuntimeError("v3 manifest digest mismatch")
        v2_package = parse_package("EVIDENCE/R-ZEROSHARP-COMP/kill_package_v2.out")
        direct_records = parse_hash_lines(
            "EVIDENCE/R-DIRECT-CERT/integrity_hashes_wave4_s15_v2.txt"
        )
        walsh_records = parse_hash_lines(
            "EVIDENCE/R-WALSH-MAX/wave19_evidence_sha256_manifest_v3.out"
        )
        v1_records = parse_package("EVIDENCE/R-ZEROSHARP-COMP/kill_package_v1.out")
        sets = [
            ("v3-explicit", EXPLICIT_V3),
            ("v2-package", v2_package),
            ("direct-inventory", direct_records),
            ("walsh-inventory", walsh_records),
            ("v1-package", v1_records),
        ]
        merged = merge_record_sets(sets)
        summaries = [authenticate(records, label) for label, records in sets]
        closures = [
            source_closure(direct_records, "direct-inventory"),
            source_closure(walsh_records, "walsh-inventory"),
            source_closure(v1_records, "v1-package"),
            source_closure(v2_package, "v2-package"),
        ]
        expected_counts = {
            "v3-explicit": 8,
            "v2-package": 36,
            "direct-inventory": 64,
            "walsh-inventory": 105,
            "v1-package": 10,
        }
        observed_counts = {item["label"]: item["files"] for item in summaries}
        if observed_counts != expected_counts:
            raise RuntimeError(
                f"recursive record-count mismatch: expected {expected_counts}, observed {observed_counts}"
            )
        interface = "EVIDENCE/R-DIRECT-CERT/direct_wave4_s15_g7_core_interface_v5.txt"
        if direct_records.get(interface) != INTERFACE_SHA:
            raise RuntimeError("interface is not pinned to the required digest")
        result = {
            "result": "PASS",
            "manifest_v3_sha256": MANIFEST_V3_SHA,
            "manifest_v2_sha256": MANIFEST_V2_SHA,
            "summaries": summaries,
            "unique_authenticated_paths": len(merged),
            "source_closures": closures,
            "interface_sha256": INTERFACE_SHA,
            "v1_failure_preserved": "UNLISTED_TRANSITIVE_V4_SOURCE",
            "v2_failure_preserved": "784_SHARP_RELATIONS_IN_3_ORBITS_OUTSIDE_INTERFACE",
            "network": "not_used",
            "stdin": "closed",
        }
        write_json(out_path, result)
        write_json(
            cert_path,
            {
                "result": "PASS",
                "source": "EVIDENCE/R-ZEROSHARP-COMP/kill_check_v3.py",
                "source_sha256": sha256(Path(__file__)),
                "output_sha256": sha256(out_path),
                "manifest_v3_sha256": MANIFEST_V3_SHA,
                "authenticated_unique_paths": len(merged),
            },
        )
        write_log(log_path, "AUTH-CLOSURE-V3", "PASS", started, command)
        signal.alarm(0)
        return 0
    except Exception as error:
        signal.alarm(0)
        write_json(out_path, {"result": "FAIL", "error": str(error)})
        write_log(log_path, "AUTH-CLOSURE-V3", "FAIL", started, command, f"error={error}")
        return 1


def require_pass_json(path: Path) -> dict[str, object]:
    data = json.loads(path.read_text(encoding="utf-8"))
    if data.get("result") != "PASS":
        raise RuntimeError(f"required PASS artifact is not PASS: {path.name}")
    return data


def compile_mode() -> int:
    started = time.monotonic()
    log_path = EVIDENCE / "kill_union_compile_v3.log"
    out_path = EVIDENCE / "kill_union_compile_v3.out"
    source = EVIDENCE / "kill_union_census_v3.cpp"
    binary = EVIDENCE / "kill_union_census_v3"
    command_parts = [
        "/usr/bin/clang++", "-std=c++20", "-O3", "-Wall", "-Wextra", "-pedantic",
        str(source), "-o", str(binary),
    ]
    command = " ".join(command_parts)
    try:
        require_pass_json(EVIDENCE / "kill_auth_closure_v3.out")
        completed = subprocess.run(
            command_parts,
            stdin=subprocess.DEVNULL,
            stdout=subprocess.PIPE,
            stderr=subprocess.STDOUT,
            text=True,
            timeout=180,
            check=False,
        )
        out_path.write_text(completed.stdout, encoding="utf-8")
        if completed.returncode != 0 or not binary.is_file():
            raise RuntimeError(f"compiler exit {completed.returncode}")
        details = (
            f"exit_code={completed.returncode}\nsource_sha256={sha256(source)}\n"
            f"binary_sha256={sha256(binary)}\ncompiler_output_sha256={sha256(out_path)}"
        )
        write_log(log_path, "COMPILE-UNION-CENSUS-V3", "PASS", started, command, details)
        return 0
    except Exception as error:
        write_log(log_path, "COMPILE-UNION-CENSUS-V3", "FAIL", started, command, f"error={error}")
        return 1


def parse_log(path: Path) -> dict[str, str]:
    result: dict[str, str] = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if "=" in line:
            key, value = line.split("=", 1)
            result[key] = value
    return result


def census_mode() -> int:
    started = time.monotonic()
    log_path = EVIDENCE / "kill_union_census_v3.log"
    output = EVIDENCE / "kill_union_census_v3.out"
    certificate = EVIDENCE / "kill_union_census_v3.cert"
    additions = EVIDENCE / "kill_augmented_additions_v3.txt"
    source = EVIDENCE / "kill_union_census_v3.cpp"
    binary = EVIDENCE / "kill_union_census_v3"
    interface = DIRECT / "direct_wave4_s15_g7_core_interface_v5.txt"
    command_parts = [str(binary), str(interface), str(output), str(certificate), str(additions)]
    command = " ".join(command_parts)
    try:
        require_pass_json(EVIDENCE / "kill_auth_closure_v3.out")
        compile_log = parse_log(EVIDENCE / "kill_union_compile_v3.log")
        if compile_log.get("status") != "PASS":
            raise RuntimeError("compile log is not PASS")
        if compile_log.get("source_sha256") != sha256(source):
            raise RuntimeError("source changed after compilation")
        if compile_log.get("binary_sha256") != sha256(binary):
            raise RuntimeError("binary changed after compilation")
        if sha256(interface) != INTERFACE_SHA:
            raise RuntimeError("interface digest mismatch before census")
        completed = subprocess.run(
            command_parts,
            stdin=subprocess.DEVNULL,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            timeout=1860,
            check=False,
        )
        if completed.returncode != 0:
            raise RuntimeError(
                f"census exit {completed.returncode}; stdout={completed.stdout!r}; stderr={completed.stderr!r}"
            )
        for path in (output, certificate, additions):
            if not path.is_file():
                raise RuntimeError(f"missing census artifact: {path.name}")
        details = (
            f"exit_code={completed.returncode}\nsource_sha256={sha256(source)}\n"
            f"binary_sha256={sha256(binary)}\ninput_interface_sha256={sha256(interface)}\n"
            f"output_sha256={sha256(output)}\ncertificate_sha256={sha256(certificate)}\n"
            f"additions_sha256={sha256(additions)}\nstdout_begin\n{completed.stdout}stdout_end\n"
            f"stderr_begin\n{completed.stderr}stderr_end"
        )
        write_log(log_path, "COMPLETE-UNION-CENSUS-V3", "PASS", started, command, details)
        return 0
    except Exception as error:
        write_log(log_path, "COMPLETE-UNION-CENSUS-V3", "FAIL", started, command, f"error={error}")
        return 1


def parse_key_values(path: Path) -> dict[str, str]:
    result: dict[str, str] = {}
    for number, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        if not line or "=" not in line:
            continue
        key, value = line.split("=", 1)
        if key in result:
            raise RuntimeError(f"duplicate key {key} in {path.name}:{number}")
        result[key] = value
    return result


def recurrence_total() -> tuple[int, dict[int, int]]:
    current = {2: 1}
    for _depth in range(1, 7):
        following: dict[int, int] = {}
        for classes, count in current.items():
            following[classes] = following.get(classes, 0) + count * classes * (classes - 1)
            following[classes + 1] = following.get(classes + 1, 0) + count * 2 * classes
            following[classes + 2] = following.get(classes + 2, 0) + count
        current = following
    return sum(current.values()), current


def parse_additions(path: Path) -> tuple[int, int]:
    lines = path.read_text(encoding="utf-8").splitlines()
    if len(lines) < 4 or lines[0] != "R_ZEROSHARP_COMP_LOSS_ONLY_AUGMENTED_ADDITIONS_V3":
        raise RuntimeError("bad additions header")
    summary = lines[-1]
    match = re.fullmatch(r"summary:addition_orbits=(\d+) addition_relations=(\d+)", summary)
    if match is None:
        raise RuntimeError("bad additions summary")
    orbit_count, relation_count = map(int, match.groups())
    if len(lines) - 4 != orbit_count:
        raise RuntimeError("additions record-count mismatch")
    orbit_sum = 0
    prior = None
    for line in lines[3:-1]:
        fields = line.split()
        if len(fields) != 4:
            raise RuntimeError("bad additions record")
        word, classes, loss, orbit_size = fields
        if prior is not None and word <= prior:
            raise RuntimeError("additions canonical words not strictly ordered")
        prior = word
        if not re.fullmatch(r"\d+(?:,\d+){13}", word):
            raise RuntimeError("bad additions word")
        if not classes.isdigit() or not re.fullmatch(r"\d+/\d+", loss) or not orbit_size.isdigit():
            raise RuntimeError("bad additions fields")
        orbit_sum += int(orbit_size)
    if orbit_sum != relation_count:
        raise RuntimeError("additions orbit-size sum mismatch")
    return orbit_count, relation_count


def reconcile_mode() -> int:
    started = time.monotonic()
    log_path = EVIDENCE / "kill_reconciliation_v3.log"
    out_path = EVIDENCE / "kill_reconciliation_v3.out"
    cert_path = EVIDENCE / "kill_reconciliation_v3.cert"
    command = "python3 EVIDENCE/R-ZEROSHARP-COMP/kill_check_v3.py reconcile"
    try:
        alarm(180)
        census_log = parse_log(EVIDENCE / "kill_union_census_v3.log")
        if census_log.get("status") != "PASS":
            raise RuntimeError("census log is not PASS")
        output_path = EVIDENCE / "kill_union_census_v3.out"
        census_cert_path = EVIDENCE / "kill_union_census_v3.cert"
        additions_path = EVIDENCE / "kill_augmented_additions_v3.txt"
        values = parse_key_values(output_path)
        certificate = parse_key_values(census_cert_path)
        if values.get("domain_relations") != str(DOMAIN_SIZE):
            raise RuntimeError("output domain mismatch")
        recurrence, histogram = recurrence_total()
        if recurrence != DOMAIN_SIZE:
            raise RuntimeError("independent recurrence mismatch")
        census_keys = [
            f"census_i{i}_s{s}_{bucket}"
            for i in range(2) for s in range(2) for bucket in ("lt", "eq", "gt")
        ]
        census_sum = sum(int(values[key]) for key in census_keys)
        if census_sum != DOMAIN_SIZE:
            raise RuntimeError("four-way census sum mismatch")
        required = {
            "interface_union_relations": "56656567",
            "sharp_catalog_relations": "3920",
            "sharp_catalog_orbits": "8",
            "interface_sharp_relations": "3136",
            "interface_sharp_orbits": "5",
            "omitted_sharp_relations": "784",
            "omitted_sharp_orbits": "3",
            "augmented_uncovered_nonsharp_strict": "0",
            "augmented_remaining_sharp_strict": "784",
        }
        for key, expected in required.items():
            if values.get(key) != expected:
                raise RuntimeError(f"required output mismatch: {key}")
        if certificate.get("validation") != "PASS":
            raise RuntimeError("census certificate validation is not PASS")
        if certificate.get("v1_failure_preserved") != "UNLISTED_TRANSITIVE_V4_SOURCE":
            raise RuntimeError("v1 failure not preserved")
        if certificate.get("v2_failure_preserved") != "784_SHARP_RELATIONS_IN_3_ORBITS_OUTSIDE_INTERFACE":
            raise RuntimeError("v2 failure not preserved")
        addition_orbits, addition_relations = parse_additions(additions_path)
        if addition_orbits != int(values["exception_orbits"]):
            raise RuntimeError("exception/addition orbit mismatch")
        if addition_relations != int(values["exception_relations"]):
            raise RuntimeError("exception/addition relation mismatch")
        if int(values["augmented_inherited_union_relations"]) != 56_656_567 + addition_relations:
            raise RuntimeError("augmented union arithmetic mismatch")
        if census_log.get("output_sha256") != sha256(output_path):
            raise RuntimeError("census output changed after run")
        if census_log.get("certificate_sha256") != sha256(census_cert_path):
            raise RuntimeError("census certificate changed after run")
        if census_log.get("additions_sha256") != sha256(additions_path):
            raise RuntimeError("additions changed after run")
        result = {
            "result": "PASS",
            "census_result": values.get("result"),
            "independent_recurrence_total": recurrence,
            "independent_class_histogram": histogram,
            "census_sum": census_sum,
            "exception_orbits": addition_orbits,
            "exception_relations": addition_relations,
            "smallest_exception": values.get("smallest_exception"),
            "smallest_exception_loss": values.get("smallest_exception_loss"),
            "output_sha256": sha256(output_path),
            "census_certificate_sha256": sha256(census_cert_path),
            "additions_sha256": sha256(additions_path),
            "source_sha256": sha256(EVIDENCE / "kill_union_census_v3.cpp"),
            "binary_sha256": sha256(EVIDENCE / "kill_union_census_v3"),
            "network": "not_used",
            "stdin": "closed",
        }
        write_json(out_path, result)
        write_json(
            cert_path,
            {
                "result": "PASS",
                "source_sha256": sha256(Path(__file__)),
                "output_sha256": sha256(out_path),
                "census_output_sha256": sha256(output_path),
                "census_certificate_sha256": sha256(census_cert_path),
                "additions_sha256": sha256(additions_path),
            },
        )
        write_log(log_path, "RECONCILIATION-V3", "PASS", started, command)
        signal.alarm(0)
        return 0
    except Exception as error:
        signal.alarm(0)
        write_json(out_path, {"result": "FAIL", "error": str(error)})
        write_log(log_path, "RECONCILIATION-V3", "FAIL", started, command, f"error={error}")
        return 1


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("mode", choices=("auth", "compile", "census", "reconcile"))
    mode = parser.parse_args().mode
    if mode == "auth":
        return auth_mode()
    if mode == "compile":
        return compile_mode()
    if mode == "census":
        return census_mode()
    return reconcile_mode()


if __name__ == "__main__":
    sys.exit(main())
