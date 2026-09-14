#!/usr/bin/env python3
"""Build the deterministic human-readable inventory for the PROOF_WEAK release."""

from __future__ import annotations

import csv
import hashlib
import io
from pathlib import Path
import stat
import sys


EXCLUDED = {"INVENTORY.tsv", "MANIFEST.sha256"}


def media_type(name: str) -> str:
    suffix = Path(name).suffix.lower()
    return {
        ".cpp": "text/x-c++src",
        ".cert": "text/plain",
        ".json": "application/json",
        ".log": "text/plain",
        ".md": "text/markdown",
        ".out": "text/plain",
        ".pdf": "application/pdf",
        ".pl": "text/x-perl",
        ".py": "text/x-python",
        ".sh": "text/x-shellscript",
        ".sha256": "text/plain",
        ".tar": "application/x-tar",
        ".tex": "application/x-tex",
        ".tsv": "text/tab-separated-values",
        ".txt": "text/plain",
    }.get(suffix, "application/octet-stream")


def line_format(data: bytes, kind: str) -> str:
    if not kind.startswith("text/") and kind not in {
        "application/json",
        "application/x-tex",
    }:
        return "binary"
    try:
        data.decode("utf-8")
    except UnicodeDecodeError:
        return "non-UTF-8"
    crlf = data.count(b"\r\n")
    bare_cr = data.count(b"\r") - crlf
    lf = data.count(b"\n")
    if bare_cr:
        return f"UTF-8; LF={lf}; CRLF={crlf}; bare-CR={bare_cr}"
    if crlf:
        return f"UTF-8; LF={lf - crlf}; CRLF={crlf}"
    return f"UTF-8; LF={lf}"


def role(name: str) -> tuple[str, str]:
    if name == "output/pdf/proof_weak.pdf":
        return "publication", "typeset theorem and proof"
    if name == "latex/main.tex":
        return "publication", "authoritative manuscript source"
    if name.startswith("source/"):
        return "external-premise", "supplied prior-work source"
    if name.startswith("propositions/P-SLE14-001/"):
        return "promoted-premise", "P-SLE14-001 proof, audit, or replay material"
    if name.startswith("propositions/P-SELECTED-ONE-001/"):
        return "promoted-premise", "P-SELECTED-ONE-001 proof, audit, or replay material"
    if name.startswith("propositions/P-ZSC-FP-001/"):
        return "promoted-premise", "P-ZSC-FP-001 proof, audit, or replay material"
    if name.startswith("propositions/"):
        return "provenance", "dependency audit/replay scope"
    if name.startswith("verification/R-ZEROSHARP-AVG-WEAK-001-v2/"):
        return "final-cadence", "exact promoted weak-theorem candidate or verification record"
    if name.startswith("verification/"):
        return "provenance", "manual attestation or build transcript"
    if name.startswith("replay/"):
        return "reproducibility", "offline integrity/replay tooling"
    if name.startswith("definitions/") or name in {
        "PUBLICATION_STATEMENT.md",
        "STATEMENT_WEAK.md",
    }:
        return "statement", "definitions, scope, and theorem contract"
    return "publication-admin", "package navigation, status, build, QA, or disclosure"


def inventory_payload(root: Path) -> tuple[bytes, int]:
    rows: list[list[str]] = []
    for path in sorted(root.rglob("*"), key=lambda item: item.relative_to(root).as_posix()):
        mode = path.lstat().st_mode
        name = path.relative_to(root).as_posix()
        if stat.S_ISDIR(mode) and not path.is_symlink():
            continue
        if not stat.S_ISREG(mode) or path.is_symlink():
            raise RuntimeError(f"nonregular package object: {name}")
        if name in EXCLUDED:
            continue
        kind = media_type(name)
        category, purpose = role(name)
        # Derive every byte-dependent field from one snapshot of the file.
        data = path.read_bytes()
        rows.append(
            [
                name,
                str(len(data)),
                hashlib.sha256(data).hexdigest(),
                kind,
                line_format(data, kind),
                category,
                purpose,
            ]
        )

    handle = io.StringIO(newline="")
    try:
        writer = csv.writer(handle, delimiter="\t", lineterminator="\n")
        writer.writerow(
            ["relative_path", "bytes", "sha256", "media_type", "line_format", "role", "purpose"]
        )
        writer.writerows(rows)
        payload = handle.getvalue().encode("utf-8")
    finally:
        handle.close()
    return payload, len(rows)


def main(arguments: list[str]) -> int:
    if arguments not in ([], ["--check"]):
        raise RuntimeError("usage: build_inventory.py [--check]")
    root = Path(__file__).resolve().parent.parent
    destination = root / "INVENTORY.tsv"
    payload, count = inventory_payload(root)
    if arguments == ["--check"]:
        if not destination.is_file() or destination.is_symlink():
            raise RuntimeError("missing regular INVENTORY.tsv")
        if destination.read_bytes() != payload:
            raise RuntimeError("INVENTORY.tsv is stale or inconsistent with package payload")
        print(f"verified {destination} with {count} payload rows")
        return 0

    temporary = destination.with_suffix(".tsv.tmp")
    with temporary.open("wb") as handle:
        handle.write(payload)
        handle.flush()
    temporary.replace(destination)
    print(f"wrote {destination} with {count} payload rows")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main(sys.argv[1:]))
    except Exception as error:
        print(f"inventory failure: {error}", file=sys.stderr)
        raise SystemExit(1)
