#!/usr/bin/env python3
"""Fail-closed, standard-library helpers for the PROOF_WEAK replay scripts."""

from __future__ import annotations

import hashlib
import io
import json
import os
from pathlib import Path, PurePosixPath
import re
import stat
import sys
import tarfile
import tempfile


SHA256_RE = re.compile(r"^[0-9a-f]{64}$")
MANIFEST_RE = re.compile(r"^([0-9a-f]{64})  (.+)$")


def fail(message: str) -> "None":
    raise RuntimeError(message)


def regular(path: Path) -> Path:
    try:
        mode = path.lstat().st_mode
    except FileNotFoundError:
        fail(f"missing input: {path}")
    if not stat.S_ISREG(mode) or path.is_symlink():
        fail(f"input is not a regular non-symlink file: {path}")
    return path


def digest(path: Path) -> str:
    value = hashlib.sha256()
    with regular(path).open("rb") as handle:
        for block in iter(lambda: handle.read(1 << 20), b""):
            value.update(block)
    return value.hexdigest()


def safe_name(text: str) -> str:
    if not text or "\x00" in text or "\\" in text:
        fail(f"unsafe archive/manifest name: {text!r}")
    candidate = PurePosixPath(text)
    if candidate.is_absolute() or any(part in ("", ".", "..") for part in candidate.parts):
        fail(f"unsafe archive/manifest name: {text!r}")
    normalized = candidate.as_posix()
    if normalized != text or normalized.startswith("/"):
        fail(f"noncanonical archive/manifest name: {text!r}")
    return normalized


def parse_sha_list(text: str, label: str) -> dict[str, str]:
    entries: dict[str, str] = {}
    for number, line in enumerate(text.splitlines(), 1):
        match = MANIFEST_RE.fullmatch(line)
        if match is None:
            fail(f"bad checksum line {number} in {label}")
        expected, name = match.groups()
        name = safe_name(name)
        if name in entries:
            fail(f"duplicate checksum member: {name}")
        entries[name] = expected
    if not entries:
        fail(f"empty checksum list: {label}")
    return entries


def load_sha_list(path: Path) -> dict[str, str]:
    text = regular(path).read_text(encoding="utf-8")
    return parse_sha_list(text, str(path))


def verify_blob(data: bytes, expected: str, expected_size: int | None, label: str) -> None:
    if SHA256_RE.fullmatch(expected) is None:
        fail(f"invalid expected SHA-256 for {label}")
    if expected_size is not None and len(data) != expected_size:
        fail(f"size mismatch for {label}: {len(data)} != {expected_size}")
    actual = hashlib.sha256(data).hexdigest()
    if actual != expected:
        fail(f"SHA-256 mismatch for {label}: {actual} != {expected}")


def verify_file(path: Path, expected: str, expected_size: int | None = None) -> None:
    if SHA256_RE.fullmatch(expected) is None:
        fail("invalid expected SHA-256")
    actual_size = regular(path).stat().st_size
    if expected_size is not None and actual_size != expected_size:
        fail(f"size mismatch for {path}: {actual_size} != {expected_size}")
    actual = digest(path)
    if actual != expected:
        fail(f"SHA-256 mismatch for {path}: {actual} != {expected}")


def verify_sha_list(base: Path, manifest: Path) -> dict[str, str]:
    base = base.resolve()
    entries = load_sha_list(manifest)
    for name, expected in entries.items():
        path = base.joinpath(*PurePosixPath(name).parts)
        try:
            path.resolve().relative_to(base)
        except ValueError:
            fail(f"manifest path escapes base: {name}")
        verify_file(path, expected)
    return entries


def validate_tar_members(
    handle: tarfile.TarFile, expected: dict[str, tuple[str, int | None]]
) -> list[tarfile.TarInfo]:
    members = handle.getmembers()
    seen: set[str] = set()
    for member in members:
        name = safe_name(member.name)
        if name in seen:
            fail(f"duplicate tar member: {name}")
        seen.add(name)
        if not member.isfile():
            fail(f"tar member is not a regular file: {name} (type={member.type!r})")
        if member.size < 0:
            fail(f"negative tar member size: {name}")
    if seen != set(expected):
        missing = sorted(set(expected) - seen)
        extra = sorted(seen - set(expected))
        fail(f"tar member-set mismatch; missing={missing!r}; extra={extra!r}")
    for member in members:
        expected_hash, expected_size = expected[member.name]
        if expected_size is not None and member.size != expected_size:
            fail(f"tar member size mismatch: {member.name}")
        source = handle.extractfile(member)
        if source is None:
            fail(f"cannot read tar member: {member.name}")
        value = hashlib.sha256()
        size = 0
        for block in iter(lambda: source.read(1 << 20), b""):
            value.update(block)
            size += len(block)
        if size != member.size or value.hexdigest() != expected_hash:
            fail(f"tar member authentication failure: {member.name}")
    return members


def extract_authenticated(
    archive: Path,
    expected: dict[str, tuple[str, int | None]],
    destination: Path,
    expected_archive_hash: str,
    expected_archive_size: int,
) -> None:
    # Authentication and both tar passes use the same immutable in-memory snapshot.
    archive_bytes = regular(archive).read_bytes()
    verify_blob(archive_bytes, expected_archive_hash, expected_archive_size, str(archive))
    with tarfile.open(fileobj=io.BytesIO(archive_bytes), mode="r:*") as handle:
        members = validate_tar_members(handle, expected)
        destination.mkdir(parents=True, exist_ok=False)
        by_name = {member.name: member for member in members}
        for name in sorted(expected):
            target = destination.joinpath(*PurePosixPath(name).parts)
            target.parent.mkdir(parents=True, exist_ok=True)
            source = handle.extractfile(by_name[name])
            if source is None:
                fail(f"cannot reopen tar member: {name}")
            with target.open("xb") as output:
                for block in iter(lambda: source.read(1 << 20), b""):
                    output.write(block)


def safe_extract_sha(
    archive: Path,
    manifest: Path,
    destination: Path,
    archive_hash: str,
    archive_size: int,
    manifest_hash: str,
    manifest_size: int,
) -> None:
    manifest_bytes = regular(manifest).read_bytes()
    verify_blob(manifest_bytes, manifest_hash, manifest_size, str(manifest))
    try:
        manifest_text = manifest_bytes.decode("utf-8")
    except UnicodeDecodeError:
        fail("checksum manifest is not UTF-8")
    entries = parse_sha_list(manifest_text, str(manifest))
    expected = {name: (value, None) for name, value in entries.items()}
    extract_authenticated(archive, expected, destination, archive_hash, archive_size)


def safe_extract_json(
    archive: Path,
    manifest: Path,
    destination: Path,
    manifest_hash: str,
    manifest_size: int,
) -> None:
    manifest_bytes = regular(manifest).read_bytes()
    verify_blob(manifest_bytes, manifest_hash, manifest_size, str(manifest))
    try:
        payload = json.loads(manifest_bytes.decode("utf-8"))
    except (UnicodeDecodeError, json.JSONDecodeError):
        fail("JSON evidence manifest is not valid UTF-8 JSON")
    required_keys = {
        "archive",
        "archive_bytes",
        "archive_sha256",
        "deterministic_tar",
        "member_count",
        "members",
        "network",
        "result",
        "stdin",
    }
    if not isinstance(payload, dict) or set(payload) != required_keys:
        fail("JSON evidence manifest has an unexpected top-level schema")
    if (
        payload["result"] != "PASS"
        or payload["network"] != "not_used"
        or payload["stdin"] != "closed"
    ):
        fail("JSON evidence manifest is not a closed PASS manifest")
    if not isinstance(payload["archive"], str) or not payload["archive"]:
        fail("JSON evidence archive provenance is not a nonempty string")
    archive_size = payload["archive_bytes"]
    if type(archive_size) is not int or archive_size < 0:
        fail("JSON evidence archive size is not a nonnegative integer")
    archive_hash = payload["archive_sha256"]
    if not isinstance(archive_hash, str) or SHA256_RE.fullmatch(archive_hash) is None:
        fail("JSON evidence archive SHA-256 is invalid")
    deterministic_tar = {
        "format": "GNU",
        "gid": 0,
        "gname": "",
        "mode": "0444",
        "mtime": 0,
        "uid": 0,
        "uname": "",
    }
    tar_declaration = payload["deterministic_tar"]
    if (
        not isinstance(tar_declaration, dict)
        or set(tar_declaration) != set(deterministic_tar)
        or any(
            type(tar_declaration[key]) is not type(expected_value)
            or tar_declaration[key] != expected_value
            for key, expected_value in deterministic_tar.items()
        )
    ):
        fail("JSON deterministic-tar declaration is not the pinned schema")
    raw_members = payload["members"]
    member_count = payload["member_count"]
    if type(member_count) is not int or member_count <= 0:
        fail("JSON evidence member count is not a positive integer")
    if not isinstance(raw_members, list) or len(raw_members) != member_count:
        fail("JSON evidence manifest member count mismatch")
    expected: dict[str, tuple[str, int | None]] = {}
    for row in raw_members:
        if not isinstance(row, dict) or set(row) != {
            "archive_name",
            "bytes",
            "sha256",
            "source_path",
        }:
            fail("bad JSON evidence member row")
        if not isinstance(row["archive_name"], str):
            fail("JSON evidence archive member name is not a string")
        name = safe_name(row["archive_name"])
        value = row["sha256"]
        size = row["bytes"]
        source_path = row["source_path"]
        if (
            not isinstance(value, str)
            or SHA256_RE.fullmatch(value) is None
            or name in expected
            or type(size) is not int
            or size < 0
            or not isinstance(source_path, str)
            or not source_path
        ):
            fail(f"bad or duplicate JSON evidence member: {name}")
        expected[name] = (value, size)
    extract_authenticated(archive, expected, destination, archive_hash, archive_size)


def package_files(root: Path, manifest_relative: str) -> dict[str, Path]:
    root = root.resolve()
    result: dict[str, Path] = {}
    for path in root.rglob("*"):
        relative = path.relative_to(root).as_posix()
        mode = path.lstat().st_mode
        if stat.S_ISDIR(mode) and not path.is_symlink():
            continue
        if not stat.S_ISREG(mode) or path.is_symlink():
            fail(f"package contains a symlink or special file: {relative}")
        name = safe_name(relative)
        if name != manifest_relative:
            result[name] = path
    return result


def verify_package(root: Path, manifest: Path) -> None:
    root = root.resolve()
    manifest = regular(manifest).resolve()
    try:
        manifest_relative = manifest.relative_to(root).as_posix()
    except ValueError:
        fail("package manifest is outside package root")
    expected = load_sha_list(manifest)
    if manifest_relative in expected:
        fail("package manifest must not list itself")
    actual = package_files(root, manifest_relative)
    if set(actual) != set(expected):
        missing = sorted(set(expected) - set(actual))
        extra = sorted(set(actual) - set(expected))
        fail(f"package file-set mismatch; missing={missing!r}; unmanifested={extra!r}")
    for name, path in actual.items():
        verify_file(path, expected[name])


def build_manifest(root: Path, output: Path) -> None:
    root = root.resolve()
    output = output.absolute()
    try:
        relative = output.relative_to(root).as_posix()
    except ValueError:
        fail("manifest output is outside package root")
    files = package_files(root, relative)
    lines = [f"{digest(files[name])}  {name}\n" for name in sorted(files)]
    fd, temporary_name = tempfile.mkstemp(prefix=".manifest.", dir=root)
    temporary = Path(temporary_name)
    try:
        with os.fdopen(fd, "w", encoding="utf-8", newline="\n") as handle:
            handle.writelines(lines)
            handle.flush()
            os.fsync(handle.fileno())
        os.replace(temporary, output)
    finally:
        if temporary.exists():
            temporary.unlink()


def load_key_value_file(path: Path) -> dict[str, str]:
    rows: dict[str, str] = {}
    for number, line in enumerate(regular(path).read_text(encoding="utf-8").splitlines(), 1):
        if "=" not in line:
            fail(f"bad key-value line {number} in {path}")
        key, value = line.split("=", 1)
        if not key or key in rows:
            fail(f"empty or duplicate key on line {number} in {path}")
        rows[key] = value
    if not rows:
        fail(f"empty key-value file: {path}")
    return rows


def release_gate(root: Path) -> None:
    """Reject an incomplete or visibly contaminated publication staging tree."""
    root = root.resolve()
    required = [
        "README.md",
        "PUBLICATION_STATEMENT.md",
        "STATEMENT_WEAK.md",
        "PROMOTION_RECORDS.md",
        "RELOCATION_MAP.md",
        "BUILD.md",
        "ENVIRONMENT.md",
        "NOTICE.md",
        "SUBMISSION_CHECKLIST.md",
        "PDF_QA.md",
        "REPLAY_RESULTS.md",
        "INVENTORY.tsv",
        "latex/main.tex",
        "output/pdf/proof_weak.pdf",
        "source/levine_hat_improved_upper.pdf",
        "propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md",
        "propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md",
        "propositions/P-SELECTED-ONE-001/HISTORICAL_REPLAY_WARNING.md",
        "propositions/P-ZSC-FP-001/CLAIM_CONTRACT_v4.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/CLAIM_CONTRACT_v2.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/LEAKAGE_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/HOSTILE_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/RECONSTRUCTION_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/COMPARISON_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/CANDIDATE_PROOF_v2.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PACKAGE_MANIFEST_v2.sha256",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PROMOTED_DEPENDENCIES_v2.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/LEAKAGE_INPUT_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/HOSTILE_INPUT_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/RECONSTRUCTION_INPUT_v1.md",
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/COMPARISON_INPUT_v1.md",
        "verification/build/PDF_BUILD_LOG_v1.txt",
        "verification/replay/PRESEAL_FULL_REPLAY_v1.cert",
        "verification/replay/PRESEAL_FULL_REPLAY_v1.log",
        "verification/replay/PRESEAL_FULL_REPLAY_v1.out",
        "replay/build_inventory.py",
        "replay/build_manifest.sh",
        "replay/replay_selected_one.sh",
        "replay/replay_sle14.sh",
        "replay/replay_support.py",
        "replay/replay_zsc_fp.sh",
        "replay/verify_all.sh",
        "propositions/P-SLE14-001/evidence/RUN_PLAN_v6.md",
        "propositions/P-SLE14-001/evidence/universal_checker_v6.cpp",
        "propositions/P-SLE14-001/evidence/reference.out",
        "propositions/P-SLE14-001/evidence/reference.log",
        "propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256",
        "propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_v2.tar",
        "propositions/P-SELECTED-ONE-001/PACKAGE_MANIFEST_v2.sha256",
        "propositions/P-SELECTED-ONE-001/PACKAGE_SEAL_v2.sha256",
        "propositions/P-ZSC-FP-001/EVIDENCE_ARCHIVE_v3.tar",
        "propositions/P-ZSC-FP-001/EVIDENCE_MANIFEST_v3.json",
    ]
    for name in required:
        regular(root.joinpath(*PurePosixPath(name).parts))

    pinned = {
        "STATEMENT_WEAK.md": ("968a761ae66a8e32616c458da38448f927b19d14be106ad96c1165b3744e34a4", 3061),
        "PUBLICATION_STATEMENT.md": ("888600f93e5880e49e6546581e57302829bf1deddcabded2dd0e8faff990b601", 5240),
        "PROMOTION_RECORDS.md": ("b5b1c28ee61f1f093531c28d3ff850bbfa6743452f3d164158ee0e88c811696a", 3027),
        "latex/main.tex": ("334295e01e90473aca60b63b715c217cbaabe0f965429d922b10117b7083d414", 20153),
        "output/pdf/proof_weak.pdf": ("8b9872d2d1aedc029f1918b3f2150cfdad314fdc3c2b18531416adc927362e71", 390699),
        "source/levine_hat_improved_upper.pdf": ("392d088130026a24f9024153c56832f0f343c6472861191dbd7b24c53b7f18b1", 252745),
        "propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md": ("fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd", 2175),
        "propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md": ("204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191", 8405),
        "propositions/P-ZSC-FP-001/CLAIM_CONTRACT_v4.md": ("a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b", 6532),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/CANDIDATE_PROOF_v2.md": ("daee5d6aaeabfb62caaa9ef53160cd96ea7daf6f2a527a5683e78501aec65b62", 9135),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/CLAIM_CONTRACT_v2.md": ("372a56237be4519c46b51ef8d6cc75beb60b2bb4e5f4bd13e339571310a09842", 5897),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PACKAGE_MANIFEST_v2.sha256": ("46d48fd28ae976f7a1efdaae0a89539ea4b3f5ad3e724175b1972a7b1641fdbd", 1008),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PREAUDIT_RECONSTRUCTION_BRIEF_v2.md": ("70189933f97ee711fdf0c72b85aa427785219eb2b5797a75cd526264cb5f5281", 738),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/candidate/PROMOTED_DEPENDENCIES_v2.md": ("07cf0f5a0cbf1028e410f3981a111679f49b3f9da7fef28e3c3c8f5e4409af91", 7471),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/LEAKAGE_v1.md": ("855c802bff1d5d0cc40aa9b28ff03984f9cd755d9f4728e25d2f22d8b139c17b", 3984),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/HOSTILE_v1.md": ("d05a39ef7ff7cd56439604bc1a01e73fb3941f25d4a8d4f6bacb37882053c477", 61355),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/RECONSTRUCTION_v1.md": ("7c8e99b911e3b6dfed3073fc6312f9a4b98dff5a7452d9bfab5aee7d868c528e", 13304),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/audits/COMPARISON_v1.md": ("04013521add008fffa3dc88be7361164329d73f8dcc46584a006c6ae0e22e425", 12129),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/LEAKAGE_INPUT_v1.md": ("e40a7843b2e482d575ceb2c29d76a2d8d5d01714f7be0708e2672275a7197e7a", 1669),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/HOSTILE_INPUT_v1.md": ("c704ea7e3990eccb219efaaa7238bc7d495d6beef468e41f73387aa225660a49", 2026),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/RECONSTRUCTION_INPUT_v1.md": ("a0078ff85740c80a171177efff1e7094160b0488bb0fffed1da05b3189561149", 1567),
        "verification/R-ZEROSHARP-AVG-WEAK-001-v2/manifests/COMPARISON_INPUT_v1.md": ("79418a435f88b9928b26c47583b738cff627c3dc46d5b905139bc53084434b63", 2700),
    }
    for name, (expected_hash, expected_size) in pinned.items():
        verify_file(root.joinpath(*PurePosixPath(name).parts), expected_hash, expected_size)

    replay_dir = root / "verification/replay"
    replay_output = replay_dir / "PRESEAL_FULL_REPLAY_v1.out"
    replay_log = replay_dir / "PRESEAL_FULL_REPLAY_v1.log"
    replay_cert = load_key_value_file(replay_dir / "PRESEAL_FULL_REPLAY_v1.cert")
    if replay_cert != {
        "family": "R-ZEROSHARP-AVG-WEAK",
        "mode": "PUBLICATION-PRESEAL-FULL-REPLAY-V1",
        "output_sha256": replay_cert.get("output_sha256", ""),
        "log_sha256": replay_cert.get("log_sha256", ""),
        "exit_code": "0",
        "result": "PASS",
    }:
        fail("pre-seal replay certificate has an unexpected schema or non-PASS result")
    verify_file(replay_output, replay_cert["output_sha256"])
    verify_file(replay_log, replay_cert["log_sha256"])
    replay_metadata = load_key_value_file(replay_log)
    expected_metadata_keys = {
        "family",
        "mode",
        "started_utc",
        "stdin",
        "network",
        "replay_sle14.sh_sha256",
        "replay_selected_one.sh_sha256",
        "replay_zsc_fp.sh_sha256",
        "replay_support.py_sha256",
        "replay_sle14.sh_exit_code",
        "replay_sle14.sh_wall_seconds",
        "replay_selected_one.sh_exit_code",
        "replay_selected_one.sh_wall_seconds",
        "replay_zsc_fp.sh_exit_code",
        "replay_zsc_fp.sh_wall_seconds",
        "finished_utc",
        "exit_code",
        "status",
    }
    if set(replay_metadata) != expected_metadata_keys:
        fail("pre-seal replay metadata has an unexpected key set")
    fixed_metadata = {
        "family": "R-ZEROSHARP-AVG-WEAK",
        "mode": "PUBLICATION-PRESEAL-FULL-REPLAY-V1",
        "stdin": "DEVNULL",
        "network": "not_used",
        "replay_sle14.sh_exit_code": "0",
        "replay_selected_one.sh_exit_code": "0",
        "replay_zsc_fp.sh_exit_code": "0",
        "exit_code": "0",
        "status": "PASS",
    }
    for key, value in fixed_metadata.items():
        if replay_metadata.get(key) != value:
            fail(f"pre-seal replay metadata mismatch: {key}")
    for name in (
        "replay_sle14.sh",
        "replay_selected_one.sh",
        "replay_zsc_fp.sh",
        "replay_support.py",
    ):
        if replay_metadata.get(f"{name}_sha256") != digest(root / "replay" / name):
            fail(f"pre-seal replay did not use the distributed {name}")
    for name in ("replay_sle14.sh", "replay_selected_one.sh", "replay_zsc_fp.sh"):
        elapsed = replay_metadata[f"{name}_wall_seconds"]
        if not elapsed.isdigit():
            fail(f"pre-seal replay wall time is not a nonnegative integer: {name}")
    if not replay_metadata["started_utc"] or not replay_metadata["finished_utc"]:
        fail("pre-seal replay timestamps are empty")
    replay_text = regular(replay_output).read_text(encoding="utf-8")
    for marker in (
        "P-SLE14-001 full_replay=PASS",
        "P-SELECTED-ONE-001 full_replay=PASS",
        "P-ZSC-FP-001 full_replay=PASS",
    ):
        if replay_text.count(marker) != 1:
            fail(f"pre-seal replay transcript lacks exact PASS marker: {marker}")

    promotion = regular(root / "PROMOTION_RECORDS.md").read_text(encoding="utf-8")
    if "Status: **promoted**" not in promotion or "P-WEAK-001" not in promotion:
        fail("promotion record does not declare exact promoted P-WEAK-001")
    public_statement = regular(root / "PUBLICATION_STATEMENT.md").read_text(encoding="utf-8")
    if "P-ZSC-UNION-001" in public_statement:
        fail("publication statement imports the unused P-ZSC-UNION-001 premise")
    final_pdf = regular(root / "output/pdf/proof_weak.pdf")
    if final_pdf.stat().st_size < 10_000:
        fail("final PDF is unexpectedly small")
    legacy_replay = regular(root / "propositions/P-SELECTED-ONE-001/REPLAY_v2.sh")
    if legacy_replay.lstat().st_mode & (stat.S_IXUSR | stat.S_IXGRP | stat.S_IXOTH):
        fail("sealed historical selected-one replay must remain non-executable")
    for path in (root / "output/pdf").iterdir():
        if path.name != "proof_weak.pdf":
            fail(f"nonrelease build product remains under output/pdf: {path.name}")

    forbidden_directories = [root / "internal", root / "output/rendered"]
    for path in forbidden_directories:
        if path.exists():
            fail(f"authoring/render directory remains in release tree: {path.relative_to(root)}")
    forbidden_names = {"main.pdf", "main.aux", "main.log", "main.out", "main.fls", "main.fdb_latexmk"}
    forbidden_suffixes = (".aux", ".fls", ".fdb_latexmk", ".synctex.gz")
    for path in root.rglob("*"):
        if path.is_file() and (path.name in forbidden_names or path.name.endswith(forbidden_suffixes)):
            fail(f"TeX/authoring build product remains in release tree: {path.relative_to(root)}")


def normalize_zsc_certificate(source: Path, destination: Path) -> None:
    lines = regular(source).read_text(encoding="utf-8").splitlines()
    rss = [line for line in lines if line.startswith("peak_rss_kib=")]
    elapsed = [line for line in lines if line.startswith("elapsed_seconds=")]
    if len(rss) != 1 or len(elapsed) != 1 or not lines or lines[-1] != "validation=PASS":
        fail("unexpected ZSC certificate nondeterministic-field schema")
    kept = [
        line
        for line in lines
        if not line.startswith("peak_rss_kib=") and not line.startswith("elapsed_seconds=")
    ]
    destination.write_text("\n".join(kept) + "\n", encoding="utf-8", newline="\n")


def relocate_emitter(source: Path, destination: Path, root: Path) -> None:
    text = regular(source).read_text(encoding="utf-8")
    pattern = re.compile(r'^ROOT = Path\("[^"\n]+"\)$', re.MULTILINE)
    replacement = f"ROOT = Path({str(root.resolve())!r})"
    revised, count = pattern.subn(replacement, text)
    if count != 1:
        fail(f"expected one relocatable ROOT assignment, found {count}")
    destination.parent.mkdir(parents=True, exist_ok=True)
    destination.write_text(revised, encoding="utf-8", newline="\n")


def main(arguments: list[str]) -> int:
    if not arguments:
        fail("missing helper command")
    command, *args = arguments
    if command == "verify-file" and len(args) in (2, 3):
        verify_file(Path(args[0]), args[1], int(args[2]) if len(args) == 3 else None)
    elif command == "verify-sha-list" and len(args) == 2:
        verify_sha_list(Path(args[0]), Path(args[1]))
    elif command == "safe-extract-sha" and len(args) == 7:
        safe_extract_sha(
            Path(args[0]),
            Path(args[1]),
            Path(args[2]),
            args[3],
            int(args[4]),
            args[5],
            int(args[6]),
        )
    elif command == "safe-extract-json" and len(args) == 5:
        safe_extract_json(Path(args[0]), Path(args[1]), Path(args[2]), args[3], int(args[4]))
    elif command == "verify-package" and len(args) == 2:
        verify_package(Path(args[0]), Path(args[1]))
    elif command == "build-manifest" and len(args) == 2:
        build_manifest(Path(args[0]), Path(args[1]))
    elif command == "release-gate" and len(args) == 1:
        release_gate(Path(args[0]))
    elif command == "normalize-zsc-certificate" and len(args) == 2:
        normalize_zsc_certificate(Path(args[0]), Path(args[1]))
    elif command == "relocate-emitter" and len(args) == 3:
        relocate_emitter(Path(args[0]), Path(args[1]), Path(args[2]))
    else:
        fail(f"bad helper command or arity: {command}")
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main(sys.argv[1:]))
    except Exception as error:
        print(f"FAIL_CLOSED: {error}", file=sys.stderr)
        sys.exit(1)
