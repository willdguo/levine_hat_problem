#!/usr/bin/env python3
"""Bounded administrative final-reader builder; preparation is NOT execution.

No source, filter, compiler, runner, checker or mathematical program is executed.
Only explicit allowed file bytes are hashed, copied and joined. No directory
inventory or reference-following is used. Existing BASE and source files are
never written. FINAL_v1 must not exist. The source was prepared while final v1
was candidate; --execute is prohibited until root supplies actual promotion.

Required future command (ROOT/BINDING/HASHES are exact root-supplied values):
 /usr/bin/python3 EVIDENCE/FINAL_READER/build_final_reader_v1.py \
   --root ROOT --binding BINDING --binding-sha256 HASH \
   --expected-builder-sha256 HASH --execute

The binding is a finite JSON object with exactly these keys:
 {
   "schema": "root-final-reader-binding-v1",
   "root_authorized_final_build": true,
   "root_confirms_prerequisites_remain_established": true,
   "final_id": "FINAL_ASSEMBLY_v1",
   "output_directory": "EVIDENCE/FINAL_READER/FINAL_v1",
   "current_status": "promoted",
   "proof": {"path": "CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md",
             "bytes": 28954,
             "sha256": "beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f"},
   "contract": {"path": "CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md",
                "bytes": 4854,
                "sha256": "a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf"},
   "dependency_statements": {
     "path": "CANDIDATES/FINAL_ASSEMBLY_v1/PROMOTED_DEPENDENCIES_v1.md",
     "bytes": 18419,
     "sha256": "a24ba0b58c1ce539b3149f635d07289ad87c3ab11237d4884de722adae1d582d"},
   "promotion_record": {"path": "ROOT_MUST_SUPPLY", "bytes": null, "sha256": null},
   "ledger_snapshot": {"path": "ROOT_MUST_SUPPLY", "bytes": null,
                       "sha256": null, "revision": "ROOT_MUST_SUPPLY"},
   "direct_dependencies": [
     {"local_name": "D-CATALOG", "premise_id": "LOCAL_HIGH_CATALOGUE_v2"},
     {"local_name": "D-SEEDS", "premise_id": "NINE_SEED_EXTENSION_v1"},
     {"local_name": "D-COMP", "premise_id": "COMPONENT_AVERAGING_v1"},
     {"local_name": "D-ATTAIN", "premise_id": "ATTAINMENT_v1"},
     {"local_name": "D-SHARP", "premise_id": "P_SELECTED_ONE_001_v2"},
     {"local_name": "D-NONSEP", "premise_id": "P_SLE14_001_v1"},
     {"local_name": "D-MATRIX", "premise_id": "BALANCED_MATRIX_BOUND_v1"},
     {"local_name": "D-LOW", "premise_id": "ALL_LOW_CONNECTED_v4"}
   ],
   "external_audit": {
     "has_run_for_exact_version": false,
     "record": null,
     "disclosure": "ROOT_MUST_SUPPLY exact final outside-review status"
   }
 }

Placeholders/null promotion metadata fail closed. If final is independently
audited, root must supply true and an exact external record {path,bytes,sha256}.
The binding and hashes are administrative status authority, not a new audit.
Any repaired final version requires a new immutable builder version.

Bound: at most 150 selected source files, 16 MiB source bytes, 2 MiB proof book,
24 MiB all outputs, 60 seconds checked between operations. Expected local admin
runtime is under 10 seconds. Exact selected counts/bytes are printed BEFORE copy.
All output is staged/read back before exclusive final-directory creation.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path, PurePosixPath
import re
import stat
import tempfile
import time

BUILDER_PATH = "EVIDENCE/FINAL_READER/build_final_reader_v1.py"
BASE = "EVIDENCE/FINAL_READER/BASE_v1"
PACKET_PATH = "EVIDENCE/FINAL_READER/PREREQUISITE_STATUS_PACKET_v2.json"
PACKET_SHA = "75f13e4b5c10f095af71b9d7fc7a8a1f3850c8c82741707d3db83828f35d182a"
BASE_MANIFEST_PATH = BASE + "/ORIGINAL_SOURCE_MANIFEST_v1.sha256"
BASE_MANIFEST_SHA = "ad3178b80ca8edc1f1260bbf0d4568b0591ca281bb699d9c272754bd57fbe92a"
BASE_GUIDE_PATH = BASE + "/READER_GUIDE_DRAFT_v2.md"
BASE_GUIDE_SHA = "5c15b6277b22efe4e8729c8d96ff41d1d9a4dc6e90adb5798a5ef6f2f9fed7a2"
TEMPLATE_ROOT = "EVIDENCE/FINAL_READER/FINAL_BUILDER_STAGE_v1"
TEMPLATES = {
    "guide": (TEMPLATE_ROOT + "/READER_GUIDE_TEMPLATE_v1.md", 19150,
              "adac5649c9103d454a8b9ce78ea2a9c411c12479957180111eec3eddfff73959"),
    "status": (TEMPLATE_ROOT + "/STATUS_WRAPPER_TEMPLATE_v1.md", 1770,
               "10465f4cda256f61eb867c3f8fea83a5cc7fe8cb2697fed1db49251bea85161b"),
}
FINAL_ID = "FINAL_ASSEMBLY_v1"
OUTPUT = "EVIDENCE/FINAL_READER/FINAL_v1"
FINAL_FILES = {
    "proof": {"path": "CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md", "bytes": 28954,
              "sha256": "beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f"},
    "contract": {"path": "CANDIDATES/FINAL_ASSEMBLY_v1/CLAIM_CONTRACT_v1.md", "bytes": 4854,
                 "sha256": "a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf"},
    "dependency_statements": {"path": "CANDIDATES/FINAL_ASSEMBLY_v1/PROMOTED_DEPENDENCIES_v1.md", "bytes": 18419,
                              "sha256": "a24ba0b58c1ce539b3149f635d07289ad87c3ab11237d4884de722adae1d582d"},
}
DIRECT = [
    {"local_name": "D-CATALOG", "premise_id": "LOCAL_HIGH_CATALOGUE_v2"},
    {"local_name": "D-SEEDS", "premise_id": "NINE_SEED_EXTENSION_v1"},
    {"local_name": "D-COMP", "premise_id": "COMPONENT_AVERAGING_v1"},
    {"local_name": "D-ATTAIN", "premise_id": "ATTAINMENT_v1"},
    {"local_name": "D-SHARP", "premise_id": "P_SELECTED_ONE_001_v2"},
    {"local_name": "D-NONSEP", "premise_id": "P_SLE14_001_v1"},
    {"local_name": "D-MATRIX", "premise_id": "BALANCED_MATRIX_BOUND_v1"},
    {"local_name": "D-LOW", "premise_id": "ALL_LOW_CONNECTED_v4"},
]
GRAPHS = ["INC_SINGLE_DOUBLE_v1", "INC_DENSE_SUPPORT_v1", "INC_SPARSE_SHORT_CYCLES_v1",
          "INC_RANK_NINE_TREE_v1", "INC_CLIQUE_BOUND_v1", "INC_CLIQUE_PROBABILITY_v1"]
OTHERS = ["COMPONENT_AVERAGING_v1", "LOCAL_HIGH_CATALOGUE_v2", "NINE_SEED_EXTENSION_v1",
          "P_SELECTED_ONE_001_v2", "P_SLE14_001_v1", "ATTAINMENT_v1", "BALANCED_MATRIX_BOUND_v1"]
ORDER = [FINAL_ID, "ALL_LOW_CONNECTED_v4"] + GRAPHS + OTHERS
EXCLUDED = {
    "CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CANDIDATE_PROOF.md",
    "CANDIDATES/INC_PUNCTURED_TRIANGLE_UNION_v1/CLAIM_CONTRACT.md",
}
ERRATUM = "PROOF_WEAK/propositions/P-SLE14-001/ERRATA_AND_PATH_MAP.md"
CHAPTER_STATEMENTS = {
    FINAL_ID: FINAL_FILES["dependency_statements"]["path"],
    "ALL_LOW_CONNECTED_v4": "CANDIDATES/ALL_LOW_CONNECTED_v4/PROMOTED_DEPENDENCIES_v4.md",
    "P_SELECTED_ONE_001_v2": "PROOF_WEAK/propositions/P-SELECTED-ONE-001/PROMOTED_DEPENDENCIES_v2.md",
    "P_SLE14_001_v1": "PROOF_WEAK/propositions/P-SLE14-001/PROMOTED_DEPENDENCIES_v1.md",
}


def require(condition, message):
    if not condition:
        raise SystemExit(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def json_bytes(value):
    return (json.dumps(value, indent=2, ensure_ascii=False) + "\n").encode("utf-8")


def relative(value):
    require(isinstance(value, str) and value and "\\" not in value, "Invalid relative path")
    p = PurePosixPath(value)
    require(not p.is_absolute() and ".." not in p.parts and str(p) == value,
            "Noncanonical relative path: " + value)
    require(not any(c in value for c in "\n\r\x00"), "Control byte in path")
    return value


def require_hash(value):
    require(isinstance(value, str) and re.fullmatch(r"[0-9a-f]{64}", value), "Missing/invalid SHA256")


def bound_file(value, allow_revision=False):
    keys = {"path", "bytes", "sha256"} | ({"revision"} if allow_revision else set())
    require(isinstance(value, dict) and set(value) == keys, "Unexpected file-binding fields")
    relative(value["path"])
    require(type(value["bytes"]) is int and 0 <= value["bytes"] <= 16*1024*1024, "Invalid byte size")
    require_hash(value["sha256"])
    if allow_revision:
        require(isinstance(value["revision"], str) and re.fullmatch(r"P-?\d{4,}", value["revision"]),
                "Missing immutable final ledger revision")
        require(value["path"] != "PROVED.md", "Use an immutable final ledger snapshot")
    return value


def normalized_file(value):
    return {"path": value.get("original_repository_relative_path", value.get("path")),
            "bytes": value["bytes"], "sha256": value["sha256"]}


def link(path):
    return "[`" + path + "`](" + path + ")"


def fill(template, fields):
    text = template.decode("utf-8")
    for key, value in fields.items():
        text = text.replace("@@" + key + "@@", value)
    require(not re.search(r"@@[A-Z_]+@@", text), "Unresolved editorial placeholder")
    return text.encode("utf-8")


def role(path):
    name = PurePosixPath(path).name
    if name.startswith("CANDIDATE_PROOF"):
        return "full immutable mathematical proof"
    if name.startswith("CLAIM_CONTRACT"):
        return "exact mathematical claim contract"
    if name.startswith("PROMOTED_DEPENDENCIES") or path == "STATEMENT.md":
        return "fixed definitions or exact dependency statements"
    if path == ERRATUM:
        return "authoritative nonseparated encoding/source erratum"
    if name.endswith(".tar"):
        return "unchanged complete selected-plane source/evidence archive; contains historical files and binaries"
    if "MANIFEST" in name or name.endswith(".sha256"):
        return "original source/input/package integrity manifest"
    if name.endswith(".cpp"):
        return "original mathematical computation source"
    if name.endswith((".py", ".sh", ".pl")):
        return "original computation source, runner, replay or freezing utility; not executed here"
    if "plan" in name.lower():
        return "original computation execution plan"
    if "certificate" in name.lower() or name.endswith(".cert"):
        return "completed original computation certificate"
    if name.endswith(".log"):
        return "original completed-run log (possibly empty)"
    if name.endswith((".json", ".jsonl", ".out")):
        return "original completed output, witness/member payload or summary"
    return "original required package companion/provenance file"


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", required=True)
    ap.add_argument("--binding", required=True)
    ap.add_argument("--binding-sha256", required=True)
    ap.add_argument("--expected-builder-sha256", required=True)
    ap.add_argument("--execute", action="store_true")
    args = ap.parse_args()
    require(args.execute, "No build: explicit --execute and actual root promotion binding are required")
    started = time.monotonic()
    def budget():
        require(time.monotonic() - started <= 60, "Administrative 60-second bound exceeded")
    root = Path(args.root).resolve(strict=True)
    require(root.is_dir(), "Root is not a directory")
    require(Path(__file__).resolve(strict=True) == root / BUILDER_PATH, "Run exact named builder in bound root")
    require_hash(args.expected_builder_sha256)
    require_hash(args.binding_sha256)
    binding_path = relative(args.binding)
    output = root / OUTPUT
    require(not os.path.lexists(output), "Final version already exists; never overwrite")
    # Check each path component: no symlink escapes or aliases enter the collection.
    def read(path, expected_sha, expected_size=None):
        budget()
        path = relative(path)
        at = root
        for component in PurePosixPath(path).parts:
            at = at / component
            require(not at.is_symlink(), "Symlink input: " + path)
        st = at.stat()
        require(stat.S_ISREG(st.st_mode), "Input is not a regular file: " + path)
        require(st.st_size <= 16*1024*1024, "Oversize source input")
        data = at.read_bytes()
        require(digest(data) == expected_sha, "Input SHA256 mismatch: " + path)
        require(expected_size is None or len(data) == expected_size, "Input byte-size mismatch: " + path)
        return data, stat.S_IMODE(st.st_mode)
    builder_data, builder_mode = read(BUILDER_PATH, args.expected_builder_sha256)
    binding_data, binding_mode = read(binding_path, args.binding_sha256)
    binding = json.loads(binding_data)
    keys = {"schema", "root_authorized_final_build", "root_confirms_prerequisites_remain_established",
            "final_id", "output_directory", "current_status", "proof", "contract", "dependency_statements",
            "promotion_record", "ledger_snapshot", "direct_dependencies", "external_audit"}
    require(isinstance(binding, dict) and set(binding) == keys, "Unexpected root-binding fields")
    require(binding["schema"] == "root-final-reader-binding-v1", "Wrong root-binding schema")
    require(binding["root_authorized_final_build"] is True, "Root did not authorize final build")
    require(binding["root_confirms_prerequisites_remain_established"] is True, "Prerequisite status reconfirmation missing")
    require(binding["final_id"] == FINAL_ID and binding["output_directory"] == OUTPUT, "Wrong exact final identity/output")
    require(binding["current_status"] in ("promoted", "independently audited"), "Final has not been promoted")
    for k, expected in FINAL_FILES.items():
        require(binding[k] == expected, "Changed final version: " + k)
    require(binding["direct_dependencies"] == DIRECT, "Changed final dependency interface")
    bound_file(binding["promotion_record"])
    require(binding["promotion_record"]["path"].startswith("AUDITS/FINAL_ASSEMBLY_v1/"), "Wrong final promotion location")
    bound_file(binding["ledger_snapshot"], allow_revision=True)
    external = binding["external_audit"]
    require(isinstance(external, dict) and set(external) == {"has_run_for_exact_version", "record", "disclosure"},
            "Missing exact outside-review binding")
    require(type(external["has_run_for_exact_version"]) is bool, "Outside-review status must be explicit")
    disclosure = external["disclosure"]
    require(isinstance(disclosure, str) and 20 <= len(disclosure) <= 4000
            and "ROOT_MUST_SUPPLY" not in disclosure and "@@" not in disclosure,
            "Missing final outside-review disclosure")
    if external["has_run_for_exact_version"]:
        bound_file(external["record"])
        require(binding["current_status"] == "independently audited", "Outside record requires exact root status")
    else:
        require(external["record"] is None and binding["current_status"] == "promoted",
                "Final independent-audit status unsupported")
    packet_data, _ = read(PACKET_PATH, PACKET_SHA, 62619)
    packet = json.loads(packet_data)
    manifest_data, _ = read(BASE_MANIFEST_PATH, BASE_MANIFEST_SHA, 9323)
    rows = [line.split("  ", 1) for line in manifest_data.decode("utf-8").splitlines() if line]
    require(len(rows) == 75 and len({p for h,p in rows}) == 75, "Unexpected BASE source selection")
    require(EXCLUDED <= {p for h,p in rows}, "Missing explicit obsolete module exclusions")
    require(packet["established_operative_premise_count"] == 14 and not packet["missing_metadata"], "Incomplete prerequisite packet")
    premises = {p["premise_id"]: p for p in packet["premises"]}
    require(set(premises) == set(ORDER[1:]) and len(packet["premises"]) == 14, "Wrong premise collection")
    for pid, p in premises.items():
        require(p["current_status"] in ("promoted", "independently audited"), "Unestablished premise: " + pid)
        for kind in ("proof", "contract"):
            bound_file(normalized_file(p[kind]))
    require(all(not premises[p]["declared_promoted_dependencies"] for p in GRAPHS + OTHERS),
            "Unexpected additional prerequisite dependency")
    all_low_deps = premises["ALL_LOW_CONNECTED_v4"]["declared_promoted_dependencies"]
    require(len(all_low_deps) == 6 and {d["premise_id"] for d in all_low_deps} == set(GRAPHS),
            "Changed all-low module interface")
    for dep in all_low_deps:
        p = premises[dep["premise_id"]]
        require(dep["source_contract_sha256"] == p["contract"]["sha256"] and
                dep["source_proof_sha256"] == p["proof"]["sha256"], "All-low dependency digest mismatch")
    # Sources stay explicit. BASE bytes are used where available; no inventory.
    sources = {}
    def add(path, sha, n=None, input_path=None, source_role=None):
        relative(path); require_hash(sha)
        input_path = input_path or path
        data, mode = read(input_path, sha, n)
        item = {"path": path, "bytes": len(data), "sha256": sha,
                "copy_source_repository_relative_path": input_path,
                "role": source_role or role(path), "mode_octal": oct(mode)}
        if path in sources:
            require(sources[path][0]["sha256"] == sha and sources[path][1] == data,
                    "Conflicting duplicate source: " + path)
        else:
            sources[path] = (item, data, mode)
    for sha, path in rows:
        if path not in EXCLUDED:
            add(path, sha, input_path=BASE + "/" + path)
    for item in packet["finite_explicit_proof_contract_selection"]["files"]:
        path = item["path"]
        if path in sources:
            require(sources[path][0]["bytes"] == item["bytes"] and sources[path][0]["sha256"] == item["sha256"],
                    "BASE and status packet disagree")
        else:
            add(path, item["sha256"], item["bytes"])
    for item in packet["additional_reader_statement_files"]:
        p = normalized_file(item); add(p["path"], p["sha256"], p["bytes"])
    for p in FINAL_FILES.values():
        add(p["path"], p["sha256"], p["bytes"])
    require(len(sources) == 81, "Unexpected mathematical/source collection size")
    mathematical_source_count = len(sources)
    mathematical_source_bytes = sum(v[0]["bytes"] for v in sources.values())
    for p in packet["finite_status_provenance_selection"]["files"]:
        require(p["byte_copy_authorized_for_final_collection"] is True, "Status-copy authorization missing")
        add(p["path"], p["sha256"], p["bytes"], source_role="exact prerequisite promotion/attestation provenance; supporting references not followed")
    authority = packet["status_authority"]
    add(authority["snapshot_path"], authority["sha256"], authority["bytes"], source_role="immutable prerequisite status ledger snapshot " + authority["revision"])
    for k in ("promotion_record", "ledger_snapshot"):
        p = binding[k]; add(p["path"], p["sha256"], p["bytes"], source_role="root-bound exact final " + k)
    if external["record"] is not None:
        p = external["record"]; add(p["path"], p["sha256"], p["bytes"], source_role="root-bound exact final external-audit record")
    admin = [(PACKET_PATH, PACKET_SHA, 62619), (BASE_MANIFEST_PATH, BASE_MANIFEST_SHA, 9323),
             (BASE_GUIDE_PATH, BASE_GUIDE_SHA, 21898), (BUILDER_PATH, args.expected_builder_sha256, len(builder_data)),
             (binding_path, args.binding_sha256, len(binding_data))] + [(path, sha, size) for path, size, sha in TEMPLATES.values()]
    for path, sha, size in admin:
        add(path, sha, size, source_role="byte-exact administrative assembly/status input; not a mathematical premise")
    require(len(sources) <= 150, "Source count bound exceeded")
    source_bytes = sum(v[0]["bytes"] for v in sources.values())
    require(source_bytes <= 16*1024*1024, "Source byte bound exceeded")
    # Full exact source identity/dependency/status output, independent of headers.
    final = {
        "premise_id": FINAL_ID, "current_status": binding["current_status"],
        "proof": FINAL_FILES["proof"], "contract": FINAL_FILES["contract"],
        "dependency_statements": FINAL_FILES["dependency_statements"],
        "declared_promoted_dependencies": DIRECT,
        "promotion_record_binding": binding["promotion_record"],
        "status_authority": binding["ledger_snapshot"], "external_audit": external,
    }
    complete = dict(premises); complete[FINAL_ID] = final
    nodes = []
    edges = []
    for pid in ORDER:
        p = complete[pid]
        nodes.append({"premise_id": pid, "current_status": p["current_status"],
                      "proof": normalized_file(p["proof"]), "contract": normalized_file(p["contract"])})
        for dep in p["declared_promoted_dependencies"]:
            q = complete[dep["premise_id"]]
            edges.append({"theorem": pid, "local_name": dep["local_name"], "premise": dep["premise_id"],
                          "premise_proof": normalized_file(q["proof"]), "premise_contract": normalized_file(q["contract"])})
    require(len(nodes) == 15 and len(edges) == 14, "Unexpected declared theorem graph")
    priorities = [
        ("Local catalogue and all nine seed extensions: full finite-domain coverage and complete certificates.",
         ["LOCAL_HIGH_CATALOGUE_v2", "NINE_SEED_EXTENSION_v1"]),
        ("Final ambient mask/group transport and every connected leaf, including the sharp leaves.", [FINAL_ID]),
        ("All-low original-class-bit range deficit and its use in the connected score bound.", ["ALL_LOW_CONNECTED_v4"]),
        ("The six graph proofs: exact hypotheses, multiplicities, ranks and counts.", GRAPHS),
        ("The measurable balanced-matrix theorem and its exact application in the final proof.",
         ["BALANCED_MATRIX_BOUND_v1", FINAL_ID]),
    ]
    priority_lines = ["These root-approved priorities are bound to `" + FINAL_ID + "`, proof SHA256 `" + FINAL_FILES["proof"]["sha256"] + "`. They are review requests, not recorded successful checks.\n"]
    priority_records = []
    for i, (label, ids) in enumerate(priorities, 1):
        exact = [normalized_file(complete[pid]["proof"]) for pid in ids]
        priority_records.append({"priority": i, "request": label, "exact_proofs": exact})
        priority_lines.append(str(i) + ". " + label + " Exact sources: " + "; ".join(link(p["path"]) + " (SHA256 `" + p["sha256"] + "`)" for p in exact) + ".")
    priority_text = "\n\n".join(priority_lines)
    table = ["| Chapter | Exact theorem | Current status | Full contract | Full proof |", "|---:|---|---|---|---|"]
    details = []
    for i, pid in enumerate(ORDER, 1):
        p = complete[pid]; c = normalized_file(p["contract"]); f = normalized_file(p["proof"])
        table.append("| " + str(i) + " | `" + pid + "` | " + p["current_status"] + " | " + link(c["path"]) + " | " + link(f["path"]) + " |")
        record = p["promotion_record_binding"]
        rp = record.get("path", record.get("repository_relative_path"))
        require(rp in sources and sources[rp][0]["sha256"] == record["sha256"], "Missing promotion provenance")
        deps = p["declared_promoted_dependencies"]
        dep_text = ", ".join("`" + d["local_name"] + "` → `" + d["premise_id"] + "`" for d in deps) if deps else "none"
        ext = p["external_audit"]
        ext_text = "yes" if ext["has_run_for_exact_version"] else "no"
        ext_path = (ext["record"]["path"] if ext.get("record") else ext.get("record_repository_relative_path"))
        if ext_path:
            require(ext_path in sources, "Missing external-attestation provenance")
            ext_text += "; " + link(ext_path) + ", SHA256 `" + sources[ext_path][0]["sha256"] + "`"
        details.append("### `" + pid + "`\n\nProof: `" + str(f["bytes"]) + "` bytes, SHA256 `" + f["sha256"] + "`. Contract: `" + str(c["bytes"]) + "` bytes, SHA256 `" + c["sha256"] + "`.\n\nDeclared theorem dependencies: " + dep_text + ".\n\nPromotion binding: " + link(rp) + ", SHA256 `" + record["sha256"] + "`. Outside audit for this exact version: " + ext_text + ".")
    diagram = ["```mermaid", "flowchart TD"]
    ids = {pid: "N" + str(i) for i, pid in enumerate(ORDER)}
    for pid in ORDER:
        diagram.append("  " + ids[pid] + '["' + pid + '"]')
    for e in edges:
        diagram.append("  " + ids[e["theorem"]] + " -->|" + e["local_name"] + "| " + ids[e["premise"]])
    diagram.append("```")
    auth = "Prerequisite authority: " + link(authority["snapshot_path"]) + ", revision `" + authority["revision"] + "`, SHA256 `" + authority["sha256"] + "`.\n\nFinal authority: " + link(binding["ledger_snapshot"]["path"]) + ", revision `" + binding["ledger_snapshot"]["revision"] + "`, SHA256 `" + binding["ledger_snapshot"]["sha256"] + "`. Final promotion: " + link(binding["promotion_record"]["path"]) + ", SHA256 `" + binding["promotion_record"]["sha256"] + "`."
    fields = {"FINAL_STATUS": binding["current_status"], "OUTSIDE_DISCLOSURE": disclosure,
              "READING_MAP": "\n".join(table), "STATUS_TABLE": "\n".join(table),
              "STATUS_DETAILS": "\n\n".join(details), "STATUS_AUTHORITY": auth,
              "DEPENDENCY_DIAGRAM": "\n".join(diagram), "OUTSIDE_PRIORITIES": priority_text}
    guide = fill(sources[TEMPLATES["guide"][0]][1], fields)
    status_text = fill(sources[TEMPLATES["status"][0]][1], fields)
    generated = {"READER_GUIDE.md": guide, "CURRENT_STATUS_INDEX.md": status_text}
    status_packet = {
        "collection": "FINAL_v1", "role": "administrative exact-version status wrapper; no new verification",
        "final_theorem_status": binding["current_status"], "root_final_binding": binding,
        "prerequisite_packet_binding": {"path": PACKET_PATH, "bytes": 62619, "sha256": PACKET_SHA},
        "theorem_count": 15, "premises": [complete[p] for p in ORDER],
        "outside_review_priorities": priority_records,
        "supporting_audit_record_sets_distributed": False,
        "supporting_audit_disclosure": packet["finite_status_provenance_selection"]["disclosure"],
        "mathematical_programs_executed_by_builder": False,
        "status_advanced_by_builder": False,
    }
    generated["STATUS_PACKET.json"] = json_bytes(status_packet)
    generated["DEPENDENCY_DAG.json"] = json_bytes({"edge_direction": "theorem to declared premise",
        "declaration_authority": "exact supplied claim-contract bindings; administrative identity comparison only",
        "nodes": nodes, "edges": edges})
    # Book segments are appended as BYTES. In particular, no CR normalization.
    chunks = []; offset = 0; excerpts = []
    def append(data):
        nonlocal offset
        chunks.append(data); offset += len(data)
    def editorial(text):
        append(text.encode("utf-8"))
    def excerpt(path, label, chapter=None):
        item, data, _ = sources[path]
        editorial("\n\n<!-- BEGIN EXACT SOURCE: " + path + " -->\n\nSource: " + link(path) + "; `" + str(len(data)) + "` bytes; SHA256 `" + item["sha256"] + "`.\n\n")
        excerpts.append({"source_path": path, "label": label, "chapter": chapter,
                         "offset_bytes_zero_based": offset, "length_bytes": len(data), "sha256": item["sha256"]})
        append(data)
        editorial("\n\n<!-- END EXACT SOURCE: " + path + " -->\n")
    editorial("# Complete reader proof book\n\nThis edition preserves all fifteen complete contract/proof pairs byte for byte. Editorial wrappers supply current status without changing original candidate headers. All offsets in `BOOK_EXCERPT_INDEX.json` refer to this exact UTF-8 byte stream. The original five nonseparated carriage returns are preserved and accompanied by the original erratum.\n\n")
    append(status_text)
    excerpt("STATEMENT.md", "fixed campaign statement")
    for i, pid in enumerate(ORDER, 1):
        p = complete[pid]
        editorial("\n\n# Reader chapter " + str(i) + ": `" + pid + "`\n\nCurrent exact-version status: **" + p["current_status"] + "**. The following source headers and mathematical bodies are unchanged.\n")
        if pid == "P_SLE14_001_v1":
            editorial("\nRead the following authoritative erratum together with the original nonseparated proof. It explains the five literal carriage-return defects; this edition does not normalize them.\n")
            excerpt(ERRATUM, "authoritative source erratum", pid)
        excerpt(normalized_file(p["contract"])["path"], "full claim contract", pid)
        excerpt(normalized_file(p["proof"])["path"], "full proof", pid)
        if pid in CHAPTER_STATEMENTS:
            excerpt(CHAPTER_STATEMENTS[pid], "exact dependency statements", pid)
    editorial("\n\n# Computation evidence and future-reader replay guide\n\n")
    append(guide)
    book = b"".join(chunks)
    require(len(book) <= 2*1024*1024, "Book byte bound exceeded")
    for seg in excerpts:
        a = seg["offset_bytes_zero_based"]; b = a + seg["length_bytes"]
        require(book[a:b] == sources[seg["source_path"]][1] and digest(book[a:b]) == seg["sha256"],
                "Book excerpt mismatch")
    require(sum(e["label"] == "full proof" for e in excerpts) == 15 and
            sum(e["label"] == "full claim contract" for e in excerpts) == 15, "Incomplete full-proof book")
    generated["PROOF_BOOK.md"] = book
    generated["BOOK_EXCERPT_INDEX.json"] = json_bytes({"book_path": "PROOF_BOOK.md", "book_bytes": len(book),
        "book_sha256": digest(book), "index_units": "zero-based bytes; endpoints are offset plus length",
        "original_source_bytes_unchanged": True, "source_segments": excerpts})
    source_items = [sources[p][0] for p in sorted(sources)]
    generated["SOURCE_INDEX.json"] = json_bytes({"source_count": len(sources), "source_bytes": source_bytes,
        "operative_mathematical_source_count": mathematical_source_count,
        "operative_mathematical_source_bytes": mathematical_source_bytes,
        "files": source_items,
        "selected_plane_container_manifest": "PROOF_WEAK/propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_CONTENTS_v2.sha256",
        "archive_policy": "unchanged complete original archive; no extraction or execution by builder",
        "excluded_obsolete_module_paths": sorted(EXCLUDED)})
    generated["SOURCE_MANIFEST.sha256"] = "".join(sources[p][0]["sha256"] + "  " + p + "\n" for p in sorted(sources)).encode("utf-8")
    preflight = {"operation": "administrative bytes-only copy/assembly", "source_count": len(sources),
        "source_bytes": source_bytes, "mathematical_source_count": mathematical_source_count,
        "mathematical_source_bytes": mathematical_source_bytes, "full_proof_count": 15,
        "full_contract_count": 15, "book_bytes": len(book), "hard_source_bytes": 16*1024*1024,
        "hard_total_output_bytes": 24*1024*1024, "hard_wall_seconds": 60,
        "expected_local_admin_seconds": "under 10; not a mathematical replay runtime",
        "existing_output_collision": False, "mathematical_execution": False}
    print(json.dumps({"pre_copy_bound": preflight}), flush=True)
    receipt = {"administrative_status": "staged byte integrity checked; no theorem verification or status advancement",
        "output_directory": OUTPUT, "root_binding_path": binding_path, "root_binding_sha256": args.binding_sha256,
        "builder_path": BUILDER_PATH, "builder_sha256": args.expected_builder_sha256,
        "pre_copy_bound": preflight, "original_sources_modified": False, "BASE_modified": False,
        "proof_body_bytes_rewritten": False, "mathematical_programs_executed": False,
        "original_archive_extracted": False, "supporting_audit_references_followed": False,
        "book_excerpt_count": len(excerpts), "book_excerpt_integrity_checked": True,
        "manifest_policy": "SHA256SUMS.txt covers every output except itself; its own hash is returned to root",
        "precise_omissions": [
            "full supporting cadence sets outside unchanged selected archive; selected promotion/attestation records are included",
            "obsolete punctured-triangle module and superseded all-low/final versions",
            "alternate nonseparated reconstruction and its five undistributed auxiliary files",
            "local and nine-seed platform binaries; exact sources are included",
            "unrelated search histories/pilots and older weak proof/PDF/LaTeX not used as mathematical premises"]}
    generated["BUILD_RECEIPT.json"] = json_bytes(receipt)
    require(not set(generated) & set(sources), "Editorial/source path collision")
    outputs = {p: value[1] for p, value in sources.items()}
    outputs.update(generated)
    generated_hashes = {p: digest(data) for p, data in outputs.items()}
    outputs["SHA256SUMS.txt"] = "".join(generated_hashes[p] + "  " + p + "\n" for p in sorted(outputs)).encode("utf-8")
    require(sum(map(len, outputs.values())) <= 24*1024*1024, "Total output byte bound exceeded")
    require(not os.path.lexists(output), "Final path appeared during preparation")
    # Stage/readback first. No final directory exists before all checks pass.
    with tempfile.TemporaryDirectory(prefix="levine-final-reader-stage-") as tmp:
        staged = Path(tmp)
        for path, data in outputs.items():
            budget(); target = staged / relative(path); target.parent.mkdir(parents=True, exist_ok=True)
            with target.open("xb") as handle:
                handle.write(data)
            os.chmod(target, sources[path][2] if path in sources else 0o644)
        for path, data in outputs.items():
            budget(); require((staged / path).read_bytes() == data, "Staged readback mismatch: " + path)
        for line in outputs["SOURCE_MANIFEST.sha256"].decode().splitlines():
            sha, path = line.split("  ", 1)
            require(digest((staged / path).read_bytes()) == sha, "Staged source-manifest mismatch")
        for line in outputs["SHA256SUMS.txt"].decode().splitlines():
            sha, path = line.split("  ", 1)
            require(digest((staged / path).read_bytes()) == sha, "Staged complete-manifest mismatch")
        budget()
        output.mkdir(exist_ok=False)
        # Exclusive file creation; an interrupted partial directory is never overwritten.
        for path in list(sources) + list(generated) + ["SHA256SUMS.txt"]:
            budget(); target = output / path; target.parent.mkdir(parents=True, exist_ok=True)
            with target.open("xb") as handle:
                handle.write((staged / path).read_bytes())
            os.chmod(target, sources[path][2] if path in sources else 0o644)
        for path, data in outputs.items():
            budget(); require((output / path).read_bytes() == data, "Final readback mismatch: " + path)
    print(json.dumps({"final_copy_complete": True, "output": OUTPUT, "file_count": len(outputs),
        "output_bytes": sum(map(len, outputs.values())), "elapsed_admin_seconds": time.monotonic()-started,
        "sha256sums_sha256": digest(outputs["SHA256SUMS.txt"]),
        "proof_book_sha256": digest(book), "reader_guide_sha256": digest(guide),
        "status_index_sha256": digest(status_text), "excerpt_index_sha256": digest(generated["BOOK_EXCERPT_INDEX.json"]),
        "source_manifest_sha256": digest(generated["SOURCE_MANIFEST.sha256"]),
        "build_receipt_sha256": digest(generated["BUILD_RECEIPT.json"]),
        "mathematical_execution": False, "status_advanced": False}), flush=True)


if __name__ == "__main__":
    main()
