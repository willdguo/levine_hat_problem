#!/usr/bin/env python3
"""Emit the numeric canonical zero-sharp strict-loss fixed-plane frontier."""

from __future__ import annotations

from fractions import Fraction
import hashlib
import json
import math
from pathlib import Path
import re
import signal
import sys
import time


ROOT = Path("/Users/williamguo/Documents/codex/2026-08-21")
EVIDENCE = ROOT / "EVIDENCE/R-ZEROSHARP-COMP"
INTERFACE = ROOT / "EVIDENCE/R-DIRECT-CERT/direct_wave4_s15_g7_core_interface_v5.txt"
ADDITIONS = EVIDENCE / "kill_augmented_additions_v3.txt"
RECONCILIATION = EVIDENCE / "kill_reconciliation_v4.out"
EXPECTED_HASHES = {
    INTERFACE: "78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c",
    ADDITIONS: "5dd950890a167696291fce4ddf521250ed416abbe6e42b365565e2822f3f5025",
    RECONCILIATION: "c234c7cc46d2b830aee455204a5866543acaa98af8094875b65a78f9839c8476",
}


def alarm_handler(_signum: int, _frame: object) -> None:
    raise TimeoutError("internal timeout after 60 seconds")


def regular(path: Path) -> Path:
    if path.is_symlink() or not path.is_file():
        raise RuntimeError(f"missing, nonregular, or symlink input: {path}")
    path.resolve().relative_to(ROOT.resolve())
    return path


def sha256(path: Path) -> str:
    value = hashlib.sha256()
    with regular(path).open("rb") as handle:
        for block in iter(lambda: handle.read(1 << 20), b""):
            value.update(block)
    return value.hexdigest()


def parse_word(token: str) -> tuple[int, ...]:
    fields = token.split(",")
    if len(fields) != 14 or any(not re.fullmatch(r"0|[1-9][0-9]*", field) for field in fields):
        raise RuntimeError("bad fourteen-token canonical word")
    word = tuple(map(int, fields))
    if word[:2] != (0, 1):
        raise RuntimeError("bad forced first pair")
    maximum = 0
    for position, value in enumerate(word):
        if position and value > maximum + 1:
            raise RuntimeError("restricted-growth violation")
        maximum = max(maximum, value)
    if any(word[index] == word[index + 1] for index in range(0, 14, 2)):
        raise RuntimeError("unseparated pair")
    return word


def parse_loss(token: str) -> Fraction:
    match = re.fullmatch(r"([0-9]+)/([1-9][0-9]*)", token)
    if match is None:
        raise RuntimeError("bad loss token")
    numerator, denominator = map(int, match.groups())
    if denominator & (denominator - 1) or math.gcd(numerator, denominator) != 1:
        raise RuntimeError("loss is not reduced dyadic")
    return Fraction(numerator, denominator)


def loss_text(loss: Fraction) -> str:
    return f"{loss.numerator}/{loss.denominator}"


def parse_interface() -> list[tuple[tuple[int, ...], int, Fraction, int]]:
    lines = INTERFACE.read_text(encoding="utf-8").splitlines()
    if len(lines) != 44_931 or lines[0] != "R_DIRECT_WAVE4_S15_G7_CORE_INTERFACE_V5":
        raise RuntimeError("interface header/count mismatch")
    records = []
    prior: tuple[int, ...] | None = None
    for line in lines[3:]:
        fields = line.split()
        if len(fields) != 6:
            raise RuntimeError("bad interface row")
        word = parse_word(fields[0])
        classes = int(fields[1])
        loss = parse_loss(fields[2])
        orbit_size = int(fields[3])
        if prior is not None and word <= prior:
            raise RuntimeError("interface numeric order mismatch")
        if classes != max(word) + 1 or orbit_size <= 0 or loss >= Fraction(9, 16):
            raise RuntimeError("interface predicate mismatch")
        prior = word
        records.append((word, classes, loss, orbit_size))
    return records


def parse_additions() -> list[tuple[tuple[int, ...], int, Fraction, int]]:
    lines = ADDITIONS.read_text(encoding="utf-8").splitlines()
    if len(lines) < 4 or lines[0] != "R_ZEROSHARP_COMP_LOSS_ONLY_AUGMENTED_ADDITIONS_V3":
        raise RuntimeError("additions header mismatch")
    match = re.fullmatch(
        r"summary:addition_orbits=([0-9]+) addition_relations=([0-9]+)", lines[-1]
    )
    if match is None:
        raise RuntimeError("additions summary mismatch")
    expected_orbits, expected_relations = map(int, match.groups())
    records = []
    prior: tuple[int, ...] | None = None
    for line in lines[3:-1]:
        fields = line.split()
        if len(fields) != 4:
            raise RuntimeError("bad additions row")
        word = parse_word(fields[0])
        classes = int(fields[1])
        loss = parse_loss(fields[2])
        orbit_size = int(fields[3])
        if prior is not None and word <= prior:
            raise RuntimeError("additions numeric order mismatch")
        if classes != max(word) + 1 or orbit_size <= 0 or loss >= Fraction(9, 16):
            raise RuntimeError("additions predicate mismatch")
        prior = word
        records.append((word, classes, loss, orbit_size))
    if len(records) != expected_orbits or sum(row[3] for row in records) != expected_relations:
        raise RuntimeError("additions summary arithmetic mismatch")
    return records


def write_json(path: Path, payload: object) -> None:
    path.write_text(json.dumps(payload, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def main() -> int:
    started = time.monotonic()
    cpu_started = time.process_time()
    output = EVIDENCE / "safe_zero_sharp_frontier_v5.txt"
    certificate = EVIDENCE / "safe_zero_sharp_frontier_v5.cert"
    log = EVIDENCE / "safe_zero_sharp_frontier_v5.log"
    signal.signal(signal.SIGALRM, alarm_handler)
    signal.alarm(60)
    try:
        for path, expected in EXPECTED_HASHES.items():
            if sha256(path) != expected:
                raise RuntimeError(f"authenticated input mismatch: {path.name}")
        reconciliation = json.loads(RECONCILIATION.read_text(encoding="utf-8"))
        if reconciliation.get("result") != "PASS":
            raise RuntimeError("reconciliation-v4 is not PASS")
        interface_records = parse_interface()
        additions_records = parse_additions()
        retained_sharp = [row for row in interface_records if row[2] == Fraction(3, 16)]
        if len(retained_sharp) != 5 or sum(row[3] for row in retained_sharp) != 3136:
            raise RuntimeError("retained sharp deletion mismatch")
        combined = [row for row in interface_records if row[2] != Fraction(3, 16)] + additions_records
        combined.sort(key=lambda row: row[0])
        if len({row[0] for row in combined}) != len(combined):
            raise RuntimeError("duplicate canonical representative across frontier sources")
        relation_sum = sum(row[3] for row in combined)
        if len(combined) != 53_186 or relation_sum != 65_615_083:
            raise RuntimeError("safe-frontier total mismatch")
        with output.open("w", encoding="utf-8", newline="\n") as handle:
            handle.write("R_ZEROSHARP_COMP_SAFE_ZERO_SHARP_FRONTIER_V5\n")
            handle.write(
                "semantics=one numeric-lexicographic effective-G7 representative of every separated nonsharp fixed-plane relation with exact local loss below 9/16\n"
            )
            handle.write("columns:canonical classes loss orbit_size\n")
            for word, classes, loss, orbit_size in combined:
                handle.write(
                    f"{','.join(map(str, word))} {classes} {loss_text(loss)} {orbit_size}\n"
                )
            handle.write(
                f"summary:representatives={len(combined)} relations={relation_sum}\n"
            )
        payload = {
            "result": "PASS",
            "representatives": len(combined),
            "relations": relation_sum,
            "interface_nonsharp_representatives": len(interface_records) - len(retained_sharp),
            "addition_representatives": len(additions_records),
            "output_sha256": sha256(output),
            "input_hashes": {path.name: expected for path, expected in EXPECTED_HASHES.items()},
            "stdin": "closed",
            "network": "not_used",
        }
        write_json(certificate, payload)
        status = "PASS"
        error_text = ""
        return_code = 0
    except Exception as error:
        write_json(certificate, {"result": "FAIL", "error": str(error)})
        status = "FAIL"
        error_text = f"error={error}\n"
        return_code = 1
    finally:
        signal.alarm(0)
        log.write_text(
            "mode=EMIT-SAFE-FRONTIER-V5\n"
            f"status={status}\nstdin=DEVNULL\nnetwork=not_used\n"
            "command=python3 EVIDENCE/R-ZEROSHARP-COMP/emit_safe_frontier_v5.py\n"
            f"elapsed_seconds={time.monotonic() - started:.6f}\n"
            f"cpu_seconds={time.process_time() - cpu_started:.6f}\n"
            + error_text,
            encoding="utf-8",
        )
    return return_code


if __name__ == "__main__":
    sys.exit(main())
