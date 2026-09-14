#!/usr/bin/env python3
from __future__ import annotations

import hashlib
import os
from pathlib import Path


PACKAGE_ID = "R-WALSH-SELECTED-ONE-001"
ROOT = Path(__file__).resolve().parents[2]
PACKAGE = Path(__file__).resolve().parent
V1 = ROOT / "CANDIDATES/R-WALSH-SELECTED-ONE-001"
AUDIT = ROOT / "AUDITS/R-WALSH-SELECTED-ONE-001_v1_brief-v2_reconstruction_v1.md"
EXPECTED_ARCHIVE = "b7eb5521ddf3df2949d354c156a6f4234e886237d25d5d1e06e8c061d3971487"
EXPECTED_CONTENTS = "ac5785c6d2d17a306a012c579b84ca16bf65fa41f72df6060924875e14ea219c"
EXPECTED_V1_MANIFEST = "cd4dcd9f2b19ba791d22d040fedaff344b5fb091f3c5dfb067796da9b16ddab2"
EXPECTED_V1_SEAL = "05db60efff0e82c8afa03d3cc56d785390b6e8b80e3e59ad5342cee19dfa2399"
EXPECTED_AUDIT = "5a78f321174c7d6b0016c1e5fb328aabeea4d34d882a4a88ba89db6050a4b569"


def sha(data: bytes) -> str:
    return hashlib.sha256(data).hexdigest()


def checked(path: Path, expected: str) -> bytes:
    if not path.is_file() or path.is_symlink():
        raise SystemExit(f"not a regular file: {path}")
    data = path.read_bytes()
    got = sha(data)
    if got != expected:
        raise SystemExit(f"digest mismatch: {path}\nwant={expected}\ngot={got}")
    return data


def write_exclusive(path: Path, data: bytes) -> None:
    flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL
    fd = os.open(path, flags, 0o644)
    try:
        with os.fdopen(fd, "wb") as handle:
            handle.write(data)
    except BaseException:
        try:
            path.unlink()
        except FileNotFoundError:
            pass
        raise


def records_bytes(records: list[tuple[str, str]]) -> bytes:
    return "".join(f"{digest}  {name}\n" for digest, name in records).encode("utf-8")


def main() -> None:
    outputs = [
        PACKAGE / "EVIDENCE_ARCHIVE_v2.tar",
        PACKAGE / "EVIDENCE_ARCHIVE_CONTENTS_v2.sha256",
        PACKAGE / "FREEZE_RUN_v2.out",
        PACKAGE / "PACKAGE_MANIFEST_v2.sha256",
        PACKAGE / "PACKAGE_SEAL_v2.sha256",
    ]
    present = [str(path) for path in outputs if path.exists()]
    if present:
        raise SystemExit("immutable output already exists: " + ", ".join(present))

    archive = checked(V1 / "EVIDENCE_ARCHIVE_v1.tar", EXPECTED_ARCHIVE)
    contents = checked(V1 / "EVIDENCE_ARCHIVE_CONTENTS_v1.sha256", EXPECTED_CONTENTS)
    checked(V1 / "PACKAGE_MANIFEST_v1.sha256", EXPECTED_V1_MANIFEST)
    checked(V1 / "PACKAGE_SEAL_v1.sha256", EXPECTED_V1_SEAL)
    checked(AUDIT, EXPECTED_AUDIT)
    write_exclusive(PACKAGE / "EVIDENCE_ARCHIVE_v2.tar", archive)
    write_exclusive(PACKAGE / "EVIDENCE_ARCHIVE_CONTENTS_v2.sha256", contents)

    run_record = (
        f"package={PACKAGE_ID}\n"
        "candidate_version=2\n"
        "source_candidate_version=1\n"
        f"reused_archive_sha256={EXPECTED_ARCHIVE}\n"
        f"reused_archive_contents_sha256={EXPECTED_CONTENTS}\n"
        f"v1_failed_reconstruction_audit_sha256={EXPECTED_AUDIT}\n"
        "mathematical_evidence_bytes_changed=0\n"
        "repair=remove_undefined_work_counters_from_contracted_outputs\n"
        "preaudit_hints=0\n"
        "cadence_restart_required=1\n"
        "result=FROZEN\n"
    ).encode("utf-8")
    write_exclusive(PACKAGE / "FREEZE_RUN_v2.out", run_record)

    package_names = [
        "README_v2.md",
        "CLAIM_CONTRACT_v2.md",
        "CANDIDATE_PROOF_v2.md",
        "PROMOTED_DEPENDENCIES_v2.md",
        "PREAUDIT_RECONSTRUCTION_BRIEF_v2.md",
        "CADENCE_RESET_v2.md",
        "REPLAY_v2.sh",
        "FREEZE_EVIDENCE_v2.py",
        "FREEZE_RUN_v2.out",
        "EVIDENCE_ARCHIVE_CONTENTS_v2.sha256",
        "EVIDENCE_ARCHIVE_v2.tar",
    ]
    package_records: list[tuple[str, str]] = []
    for name in sorted(package_names):
        path = PACKAGE / name
        if not path.is_file() or path.is_symlink():
            raise SystemExit(f"missing package input: {path}")
        package_records.append((sha(path.read_bytes()), name))
    package_manifest = PACKAGE / "PACKAGE_MANIFEST_v2.sha256"
    write_exclusive(package_manifest, records_bytes(package_records))

    seal_names = [
        "PACKAGE_MANIFEST_v2.sha256",
        "EVIDENCE_ARCHIVE_v2.tar",
        "EVIDENCE_ARCHIVE_CONTENTS_v2.sha256",
        "CLAIM_CONTRACT_v2.md",
        "CANDIDATE_PROOF_v2.md",
        "PROMOTED_DEPENDENCIES_v2.md",
        "PREAUDIT_RECONSTRUCTION_BRIEF_v2.md",
        "CADENCE_RESET_v2.md",
        "REPLAY_v2.sh",
        "FREEZE_EVIDENCE_v2.py",
        "FREEZE_RUN_v2.out",
    ]
    seal_records = [(sha((PACKAGE / name).read_bytes()), name) for name in seal_names]
    write_exclusive(PACKAGE / "PACKAGE_SEAL_v2.sha256", records_bytes(seal_records))


if __name__ == "__main__":
    main()
