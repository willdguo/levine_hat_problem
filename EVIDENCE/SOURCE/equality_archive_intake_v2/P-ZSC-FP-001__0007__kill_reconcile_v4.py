#!/usr/bin/env python3
"""Independent numeric reconciliation for the R-ZEROSHARP-COMP v3 census."""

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
ROUTE = ROOT / "ROUTES/R-ZEROSHARP-COMP"
EVIDENCE = ROOT / "EVIDENCE/R-ZEROSHARP-COMP"
DIRECT = ROOT / "EVIDENCE/R-DIRECT-CERT"
DOMAIN = 65_766_991
INTERFACE = 56_656_567
INTERFACE_SHA = "78b28d2798f47b0dbec2c5a06a4f04772a41b5b4ce28b2c77b7d4c286b66fc5c"


def timeout_handler(_signum: int, _frame: object) -> None:
    raise TimeoutError("internal timeout after 180 seconds")


def regular(path: Path) -> Path:
    if path.is_symlink() or not path.is_file():
        raise RuntimeError(f"missing, nonregular, or symlink input: {path}")
    path.resolve().relative_to(ROOT.resolve())
    return path


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with regular(path).open("rb") as handle:
        for block in iter(lambda: handle.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()


def parse_simple_kv(path: Path) -> dict[str, str]:
    values: dict[str, str] = {}
    for number, line in enumerate(regular(path).read_text(encoding="utf-8").splitlines(), 1):
        if not line or "=" not in line:
            continue
        key, value = line.split("=", 1)
        if key in values:
            raise RuntimeError(f"duplicate key {key} in {path.name}:{number}")
        values[key] = value
    return values


def parse_word(token: str) -> tuple[int, ...]:
    fields = token.split(",")
    if len(fields) != 14:
        raise RuntimeError("canonical word does not have fourteen tokens")
    if any(not re.fullmatch(r"0|[1-9][0-9]*", field) for field in fields):
        raise RuntimeError("noncanonical decimal word token")
    word = tuple(int(field) for field in fields)
    if word[:2] != (0, 1):
        raise RuntimeError("canonical word lacks forced first pair")
    maximum = 0
    for position, value in enumerate(word):
        if position and value > maximum + 1:
            raise RuntimeError("restricted-growth first-occurrence violation")
        maximum = max(maximum, value)
    if any(word[position] == word[position + 1] for position in range(0, 14, 2)):
        raise RuntimeError("canonical word has an unseparated endpoint pair")
    return word


def parse_loss(token: str) -> Fraction:
    match = re.fullmatch(r"([0-9]+)/([1-9][0-9]*)", token)
    if match is None:
        raise RuntimeError("malformed loss token")
    numerator, denominator = map(int, match.groups())
    if denominator & (denominator - 1) or math.gcd(numerator, denominator) != 1:
        raise RuntimeError("loss token is not reduced dyadic")
    return Fraction(numerator, denominator)


def recurrence_histogram() -> dict[int, int]:
    current = {2: 1}
    for _depth in range(1, 7):
        following: dict[int, int] = {}
        for classes, count in current.items():
            following[classes] = following.get(classes, 0) + count * classes * (classes - 1)
            following[classes + 1] = following.get(classes + 1, 0) + count * 2 * classes
            following[classes + 2] = following.get(classes + 2, 0) + count
        current = following
    if sum(current.values()) != DOMAIN:
        raise RuntimeError("independent paired-RGS recurrence total mismatch")
    return current


def canonical_partition(edges: tuple[tuple[int, int], ...]) -> tuple[int, ...]:
    rename: dict[int, int] = {}
    word: list[int] = []
    for left, right in edges:
        for value in (left, right):
            if value not in rename:
                rename[value] = len(rename)
            word.append(rename[value])
    return parse_word(",".join(map(str, word)))


def parity(value: int) -> int:
    return value.bit_count() & 1


def gl3_maps() -> list[tuple[int, ...]]:
    maps: set[tuple[int, ...]] = set()
    for a in range(1, 8):
        for b in range(1, 8):
            if b == a:
                continue
            for c in range(1, 8):
                if c in (a, b, a ^ b):
                    continue
                mapping = tuple(
                    (a if x & 1 else 0) ^ (b if x & 2 else 0) ^ (c if x & 4 else 0)
                    for x in range(8)
                )
                maps.add(mapping)
    if len(maps) != 168:
        raise RuntimeError("independent GL(3,2) order mismatch")
    return sorted(maps)


def transform_word(word: tuple[int, ...], mapping: tuple[int, ...], translation: int) -> tuple[int, ...]:
    raw = [-1] * 14
    for label in range(1, 8):
        for endpoint in range(2):
            source = 2 * (label - 1) + endpoint
            target = 2 * (mapping[label] - 1) + (endpoint ^ parity(label & translation))
            if raw[target] != -1:
                raise RuntimeError("effective-G7 token collision")
            raw[target] = word[source]
    rename: dict[int, int] = {}
    canonical: list[int] = []
    for value in raw:
        if value not in rename:
            rename[value] = len(rename)
        canonical.append(rename[value])
    return parse_word(",".join(map(str, canonical)))


def sharp_catalog(maps: list[tuple[int, ...]]) -> tuple[set[tuple[int, ...]], list[int]]:
    templates = (
        ((0, 1), (0, 1), (2, 3), (0, 2), (1, 2), (1, 3), (0, 3)),
        ((0, 1), (0, 1), (0, 2), (0, 3), (1, 3), (1, 3), (0, 3)),
        ((0, 1), (0, 1), (2, 3), (0, 4), (1, 4), (1, 4), (0, 4)),
        ((0, 1), (0, 2), (0, 3), (0, 4), (1, 4), (2, 4), (3, 4)),
        ((0, 1), (0, 2), (0, 3), (0, 4), (1, 4), (2, 4), (4, 5)),
    )
    expected = [1344, 672, 112, 448, 1344]
    catalog: set[tuple[int, ...]] = set()
    sizes: list[int] = []
    for kind, template in enumerate(templates):
        image: set[tuple[int, ...]] = set()
        for orientation in range(128):
            if kind < 3:
                allowed = parity(orientation & 75) == 0 and parity(orientation & 51) == 0
            elif kind == 3:
                allowed = (
                    parity(orientation & 75) == 0
                    and parity(orientation & 45) == 0
                    and parity(orientation & 30) == 0
                )
            else:
                allowed = (
                    parity(orientation & 75) == 1
                    and parity(orientation & 45) == 0
                    and parity(orientation & 30) == 0
                )
            if not allowed:
                continue
            oriented = tuple(
                (right, left) if orientation >> edge & 1 else (left, right)
                for edge, (left, right) in enumerate(template)
            )
            for mapping in maps:
                transformed: list[tuple[int, int] | None] = [None] * 7
                for label in range(1, 8):
                    transformed[mapping[label] - 1] = oriented[label - 1]
                if any(edge is None for edge in transformed):
                    raise RuntimeError("sharp GL(3,2) image omitted an edge")
                image.add(canonical_partition(tuple(edge for edge in transformed if edge is not None)))
        if len(image) != expected[kind]:
            raise RuntimeError(f"sharp template {kind} image-size mismatch")
        if catalog.intersection(image):
            raise RuntimeError("sharp template images overlap")
        catalog.update(image)
        sizes.append(len(image))
    if len(catalog) != 3920:
        raise RuntimeError("sharp catalog total mismatch")
    return catalog, sizes


def orbit_decomposition(
    catalog: set[tuple[int, ...]], maps: list[tuple[int, ...]]
) -> dict[tuple[int, ...], int]:
    seen: set[tuple[int, ...]] = set()
    result: dict[tuple[int, ...], int] = {}
    for seed in sorted(catalog):
        if seed in seen:
            continue
        orbit = {transform_word(seed, mapping, translation) for mapping in maps for translation in range(8)}
        if not orbit.issubset(catalog) or min(orbit) != seed:
            raise RuntimeError("sharp catalog effective-G7 orbit mismatch")
        seen.update(orbit)
        result[seed] = len(orbit)
    if len(result) != 8 or len(seen) != 3920:
        raise RuntimeError("sharp orbit count mismatch")
    return result


def loss_tables() -> tuple[list[int], list[int]]:
    direct = [0] * (1 << 14)
    opposite = [0] * (1 << 14)
    all_tokens = (1 << 14) - 1
    for mask in range(1 << 14):
        literal_best = 8
        direct_best = 8
        opposite_best = 8
        for row in range(16):
            literal = 0
            direct_cut = 0
            opposite_cut = 0
            for label in range(1, 8):
                endpoint0 = mask >> (2 * (label - 1)) & 1
                endpoint1 = mask >> (2 * (label - 1) + 1) & 1
                selected = endpoint0 if parity(label & row) else endpoint1
                literal += max(endpoint0, endpoint1) - selected
                if endpoint0 != endpoint1:
                    direct_cut += parity(label & row) != endpoint0
                    opposite_cut += parity(label & row) != endpoint1
            literal_best = min(literal_best, literal)
            direct_best = min(direct_best, direct_cut)
            opposite_best = min(opposite_best, opposite_cut)
        if literal_best != direct_best:
            raise RuntimeError("independent literal/cut loss mismatch")
        direct[mask] = literal_best
        opposite[mask] = opposite_best
    if any(direct[mask] != opposite[mask ^ all_tokens] for mask in range(1 << 14)):
        raise RuntimeError("independent endpoint-polarity complement mismatch")
    return direct, opposite


def expected_loss(word: tuple[int, ...], table: list[int]) -> Fraction:
    classes = max(word) + 1
    total = 0
    for assignment in range(1 << classes):
        mask = 0
        for token, cls in enumerate(word):
            if assignment >> cls & 1:
                mask |= 1 << token
        total += table[mask]
    return Fraction(total, 1 << classes)


def parse_interface_sharp(path: Path) -> set[tuple[int, ...]]:
    lines = regular(path).read_text(encoding="utf-8").splitlines()
    if len(lines) != 44_931 or not lines[0].startswith("R_DIRECT_WAVE4_S15_G7_CORE_INTERFACE_V5"):
        raise RuntimeError("interface header or record count mismatch")
    sharp: set[tuple[int, ...]] = set()
    prior: tuple[int, ...] | None = None
    for line in lines[3:]:
        fields = line.split()
        if len(fields) != 6:
            raise RuntimeError("malformed interface record")
        word = parse_word(fields[0])
        if prior is not None and word <= prior:
            raise RuntimeError("interface canonical words are not numerically increasing")
        prior = word
        if int(fields[1]) != max(word) + 1:
            raise RuntimeError("interface class mismatch")
        loss = parse_loss(fields[2])
        if loss == Fraction(3, 16):
            sharp.add(word)
    if len(sharp) != 5:
        raise RuntimeError("interface sharp-representative count mismatch")
    return sharp


def parse_additions(path: Path) -> tuple[list[tuple[tuple[int, ...], int, Fraction, int]], int, int]:
    lines = regular(path).read_text(encoding="utf-8").splitlines()
    if len(lines) < 4 or lines[0] != "R_ZEROSHARP_COMP_LOSS_ONLY_AUGMENTED_ADDITIONS_V3":
        raise RuntimeError("augmented-additions header mismatch")
    records: list[tuple[tuple[int, ...], int, Fraction, int]] = []
    prior: tuple[int, ...] | None = None
    for line in lines[3:-1]:
        fields = line.split()
        if len(fields) != 4:
            raise RuntimeError("malformed augmented-additions record")
        word = parse_word(fields[0])
        classes = int(fields[1])
        loss = parse_loss(fields[2])
        orbit_size = int(fields[3])
        if prior is not None and word <= prior:
            raise RuntimeError("additions canonical words are not numerically increasing")
        if classes != max(word) + 1 or orbit_size <= 0 or loss >= Fraction(9, 16):
            raise RuntimeError("additions predicate field mismatch")
        prior = word
        records.append((word, classes, loss, orbit_size))
    match = re.fullmatch(
        r"summary:addition_orbits=([0-9]+) addition_relations=([0-9]+)", lines[-1]
    )
    if match is None:
        raise RuntimeError("augmented-additions summary mismatch")
    orbit_count, relation_count = map(int, match.groups())
    if orbit_count != len(records) or relation_count != sum(item[3] for item in records):
        raise RuntimeError("augmented-additions count mismatch")
    return records, orbit_count, relation_count


def parse_class_histogram(path: Path) -> dict[int, tuple[int, int]]:
    lines = regular(path).read_text(encoding="utf-8").splitlines()
    try:
        begin = lines.index("class_histogram_begin") + 1
        end = lines.index("class_histogram_end")
    except ValueError as error:
        raise RuntimeError("missing class-histogram section") from error
    result: dict[int, tuple[int, int]] = {}
    for line in lines[begin:end]:
        fields = line.split()
        if len(fields) != 3:
            raise RuntimeError("malformed class-histogram row")
        classes, domain_count, exception_count = map(int, fields)
        if classes in result:
            raise RuntimeError("duplicate class-histogram row")
        result[classes] = (domain_count, exception_count)
    return result


def run() -> dict[str, object]:
    source = EVIDENCE / "kill_union_census_v3.cpp"
    binary = EVIDENCE / "kill_union_census_v3"
    interface_path = DIRECT / "direct_wave4_s15_g7_core_interface_v5.txt"
    output_path = EVIDENCE / "kill_union_census_v3.out"
    census_cert_path = EVIDENCE / "kill_union_census_v3.cert"
    additions_path = EVIDENCE / "kill_augmented_additions_v3.txt"
    compile_log = parse_simple_kv(EVIDENCE / "kill_union_compile_v3.log")
    census_log = parse_simple_kv(EVIDENCE / "kill_union_census_v3.log")
    if compile_log.get("status") != "PASS" or census_log.get("status") != "PASS":
        raise RuntimeError("v3 compile or census log is not PASS")
    required_hashes = (
        (source, compile_log.get("source_sha256"), census_log.get("source_sha256")),
        (binary, compile_log.get("binary_sha256"), census_log.get("binary_sha256")),
        (interface_path, INTERFACE_SHA, census_log.get("input_interface_sha256")),
        (output_path, census_log.get("output_sha256"), None),
        (census_cert_path, census_log.get("certificate_sha256"), None),
        (additions_path, census_log.get("additions_sha256"), None),
    )
    for path, expected_one, expected_two in required_hashes:
        observed = sha256(path)
        if observed != expected_one or (expected_two is not None and observed != expected_two):
            raise RuntimeError(f"v3 artifact identity mismatch: {path.name}")

    values = parse_simple_kv(output_path)
    cert_values = parse_simple_kv(census_cert_path)
    if values.get("result") != "OMITTED_NONSHARP_LOW_LOSS_FOUND" or cert_values.get("validation") != "PASS":
        raise RuntimeError("v3 census result/validation marker mismatch")

    histogram = recurrence_histogram()
    certificate_histogram = parse_class_histogram(census_cert_path)
    if certificate_histogram.keys() != histogram.keys():
        raise RuntimeError("certificate class-histogram key mismatch")
    for classes, count in histogram.items():
        if certificate_histogram[classes][0] != count:
            raise RuntimeError("certificate class-histogram count mismatch")

    maps = gl3_maps()
    catalog, template_sizes = sharp_catalog(maps)
    orbits = orbit_decomposition(catalog, maps)
    interface_sharp = parse_interface_sharp(interface_path)
    if not interface_sharp.issubset(orbits):
        raise RuntimeError("interface sharp representatives do not match sharp orbit canonicals")
    retained_relations = sum(orbits[word] for word in interface_sharp)
    omitted_orbits = set(orbits).difference(interface_sharp)
    omitted_relations = sum(orbits[word] for word in omitted_orbits)
    if retained_relations != 3136 or len(omitted_orbits) != 3 or omitted_relations != 784:
        raise RuntimeError("independent sharp retained/omitted reconciliation mismatch")

    direct, opposite = loss_tables()
    for word in catalog:
        if expected_loss(word, direct) != Fraction(3, 16) or expected_loss(word, opposite) != Fraction(3, 16):
            raise RuntimeError("independent sharp loss mismatch")

    additions, addition_orbits, addition_relations = parse_additions(additions_path)
    if not additions:
        raise RuntimeError("census reported no exception representatives")
    smallest_word, _classes, smallest_loss, _orbit = additions[0]
    if parse_word(values["smallest_exception"]) != smallest_word:
        raise RuntimeError("smallest exception identity mismatch")
    if parse_loss(values["smallest_exception_loss"]) != smallest_loss:
        raise RuntimeError("smallest exception recorded loss mismatch")
    if expected_loss(smallest_word, direct) != smallest_loss or expected_loss(smallest_word, opposite) != smallest_loss:
        raise RuntimeError("independent smallest-exception loss mismatch")

    numeric = {key: int(value) for key, value in values.items() if re.fullmatch(r"[0-9]+", value)}
    census_keys = [
        f"census_i{i}_s{s}_{bucket}"
        for i in range(2)
        for s in range(2)
        for bucket in ("lt", "eq", "gt")
    ]
    if sum(numeric[key] for key in census_keys) != DOMAIN:
        raise RuntimeError("complete census sum mismatch")
    fixed = {
        "domain_relations": DOMAIN,
        "interface_records": 44_928,
        "interface_union_relations": INTERFACE,
        "sharp_catalog_relations": 3920,
        "sharp_catalog_orbits": 8,
        "interface_sharp_relations": 3136,
        "interface_sharp_orbits": 5,
        "omitted_sharp_relations": 784,
        "omitted_sharp_orbits": 3,
        "exception_relations": addition_relations,
        "exception_orbits": addition_orbits,
        "augmented_uncovered_nonsharp_strict": 0,
        "augmented_remaining_sharp_strict": 784,
    }
    for key, expected in fixed.items():
        if numeric.get(key) != expected:
            raise RuntimeError(f"fixed census field mismatch: {key}")
    if any(numeric[f"census_i1_s{s}_{bucket}"] != 0 for s in range(2) for bucket in ("eq", "gt")):
        raise RuntimeError("interface contains a non-strict census bucket")
    if numeric["census_i1_s1_lt"] != 3136 or numeric["census_i1_s0_lt"] != INTERFACE - 3136:
        raise RuntimeError("interface/sharp overlap arithmetic mismatch")
    if numeric["census_i0_s1_lt"] != 784 or numeric["census_i0_s1_eq"] or numeric["census_i0_s1_gt"]:
        raise RuntimeError("omitted sharp census mismatch")
    if numeric["census_i0_s0_lt"] != addition_relations:
        raise RuntimeError("exception census/additions mismatch")
    expected_low = INTERFACE + 784 + addition_relations
    expected_augmented = INTERFACE + addition_relations
    expected_orbits = 44_928 + 3 + addition_orbits
    expected_safe_reps = 44_928 - 5 + addition_orbits
    expected_safe_relations = INTERFACE - 3136 + addition_relations
    arithmetic = {
        "low_loss_relations": expected_low,
        "low_loss_orbits": expected_orbits,
        "augmented_inherited_union_relations": expected_augmented,
        "smallest_safe_zero_sharp_representatives": expected_safe_reps,
        "smallest_safe_zero_sharp_relations": expected_safe_relations,
    }
    for key, expected in arithmetic.items():
        if numeric.get(key) != expected:
            raise RuntimeError(f"augmented-frontier arithmetic mismatch: {key}")
    if any(int(cert_values[key]) != numeric[key] for key in arithmetic if key in cert_values):
        raise RuntimeError("output/certificate arithmetic disagreement")

    return {
        "result": "PASS",
        "domain_relations": DOMAIN,
        "class_histogram": histogram,
        "sharp_template_sizes": template_sizes,
        "sharp_catalog_relations": len(catalog),
        "sharp_orbits": len(orbits),
        "retained_sharp_orbits": len(interface_sharp),
        "retained_sharp_relations": retained_relations,
        "omitted_sharp_orbits": len(omitted_orbits),
        "omitted_sharp_relations": omitted_relations,
        "exception_orbits": addition_orbits,
        "exception_relations": addition_relations,
        "smallest_exception": ",".join(map(str, smallest_word)),
        "smallest_exception_loss": str(smallest_loss),
        "augmented_inherited_union_relations": expected_augmented,
        "safe_zero_sharp_representatives": expected_safe_reps,
        "safe_zero_sharp_relations": expected_safe_relations,
        "source_sha256": sha256(source),
        "binary_sha256": sha256(binary),
        "census_output_sha256": sha256(output_path),
        "census_certificate_sha256": sha256(census_cert_path),
        "additions_sha256": sha256(additions_path),
        "network": "not_used",
        "stdin": "closed",
    }


def write_json(path: Path, payload: object) -> None:
    path.write_text(json.dumps(payload, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def main() -> int:
    started = time.monotonic()
    cpu_started = time.process_time()
    output = EVIDENCE / "kill_reconciliation_v4.out"
    certificate = EVIDENCE / "kill_reconciliation_v4.cert"
    log = EVIDENCE / "kill_reconciliation_v4.log"
    signal.signal(signal.SIGALRM, timeout_handler)
    signal.alarm(180)
    try:
        result = run()
        write_json(output, result)
        write_json(
            certificate,
            {
                "result": "PASS",
                "source": "EVIDENCE/R-ZEROSHARP-COMP/kill_reconcile_v4.py",
                "source_sha256": sha256(Path(__file__)),
                "output_sha256": sha256(output),
                "census_output_sha256": result["census_output_sha256"],
                "census_certificate_sha256": result["census_certificate_sha256"],
                "additions_sha256": result["additions_sha256"],
            },
        )
        status = "PASS"
        error = ""
        return_code = 0
    except Exception as exception:
        write_json(output, {"result": "FAIL", "error": str(exception)})
        status = "FAIL"
        error = f"error={exception}\n"
        return_code = 1
    finally:
        signal.alarm(0)
        log.write_text(
            "mode=INDEPENDENT-RECONCILIATION-V4\n"
            f"status={status}\n"
            "stdin=DEVNULL\nnetwork=not_used\n"
            "command=python3 EVIDENCE/R-ZEROSHARP-COMP/kill_reconcile_v4.py\n"
            f"elapsed_seconds={time.monotonic() - started:.6f}\n"
            f"cpu_seconds={time.process_time() - cpu_started:.6f}\n"
            + error,
            encoding="utf-8",
        )
    return return_code


if __name__ == "__main__":
    sys.exit(main())
