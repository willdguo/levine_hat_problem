"""Administrative hashing and immutable record creation, no mathematical computation."""
from pathlib import Path
import hashlib

root = Path(__file__).resolve().parents[2]
prefix = "INC_RANK_NINE_TREE_v1"
inputs = ["STATEMENT.md", "AUDIT_CHECKLIST.md"]
inputs += [f"CANDIDATES/{prefix}/{p}" for p in
           ("CANDIDATE_PROOF_v1.md", "CLAIM_CONTRACT_v1.md", "PREAUDIT_BRIEF_v1.md", "INPUT_MANIFEST_v1.md")]
inputs += [f"AUDITS/{prefix}/{p}" for p in
           ("LEAKAGE_v1.md", "LEAKAGE_INPUT_MANIFEST_v1.md", "HOSTILE_v1.md",
            "HOSTILE_INPUT_MANIFEST_v1.md", "RECONSTRUCTION_v1.md", "RECON_INPUT_MANIFEST_v1.md",
            "COMPARISON_v2.md", "COMPARISON_INPUT_MANIFEST_v2.md")]
hashes = {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in inputs}
checks = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "AUDIT_CHECKLIST.md": "00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200",
    f"CANDIDATES/{prefix}/CANDIDATE_PROOF_v1.md": "10421ea89200c83585e2493cc1718730f865dfec97e0088f2ec6ba57187cf163",
    f"CANDIDATES/{prefix}/CLAIM_CONTRACT_v1.md": "9c636a07afed58f9c7baf6fd785c5d593a4a119f98a4c9452cabc16d6997acbe",
    f"CANDIDATES/{prefix}/PREAUDIT_BRIEF_v1.md": "2297352d19951e4db385aca08548351c8a9614eb563bfaeb6abff2b408fc7420",
    f"AUDITS/{prefix}/HOSTILE_v1.md": "8f227b6d48fa699350708279cf2e65eaf2373d891e041cf2c2d150360a9a1109",
    f"AUDITS/{prefix}/RECONSTRUCTION_v1.md": "4d92117f6163bded4f7058d8fb6a52677a52f41d8f8f45a9892ac4edf16c2d84",
    f"AUDITS/{prefix}/COMPARISON_v2.md": "bc079f6b8bc05f734824414270c42b0e70d1dd061a107b061efa574ef0fe9702",
}
for p, expected in checks.items():
    assert hashes[p] == expected, p
body = r"""# Promotion record — [BT]INC_RANK_NINE_TREE_v1[BT]

Status: **promoted**. Recorded on 2026-09-14.

The exact contract states that every connected loopless multigraph on ten vertices with fifteen edges and at least fourteen distinct unordered endpoint pairs, under every bijective labelling of its edges by \(\mathbb F_2^4\setminus\{0\}\), has probability at least \(201/512\) that its original independent-vertex-bit crossing support is contained in no \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\). The empty support is compatible. Promoted dependencies: none.

Root read the entire proof, contract, accepted brief, author manifest, all four selected cadence records and their input manifests. Fresh leakage, hostile audit, proof-blind reconstruction, and exact comparison all passed. The reconstruction proves the same spanning-tree existence, compatible-subset counting, and original-bit event inclusion mechanism. The comparator explicitly checks the different internal derivations of those same central assertions; no candidate-only assertion is assumed or bypassed as an unproved dependency. All arguments are analytic. The reconstruction's exploratory finite enumeration is not a premise; its full provenance remains in its manifest and registry.

The hostile audit addresses all thirty-eight items of [BT]AC-0009[BT]. Root rehashed that checklist and found it unchanged at promotion, so no supplement is needed. Comparison version 2 repairs formatting only; version 1 and the explicit correction manifest remain immutable. The hostile auditor's pre-freeze serialization draft likewise remains preserved. No status or verdict transfers from the original distinct [BT]INC_RANK_NINE_v1[BT] candidate, whose nonvalidating comparison remains in force.

This exact candidate has passed every required check and is recorded in [BT]PROVED.md[BT] as promoted. It removes the ten-vertex probability dependency from the forthcoming all-low argument. The latter and the campaign target remain unpromoted.

**Cross-family or external human audit has not run for this version.** Outside-referee priorities: existence of the spanning tree for every allowed multigraph and label bijection; the complete nine-frequency compatible-subset count; the uniform original-bit law and event-inclusion direction.

## Exact bindings

| Input | SHA256 |
|---|---|
"""
body += "\n".join(f"| [BT]{p}[BT] | [BT]{hashes[p]}[BT] |" for p in inputs) + "\n"
body = body.replace("[BT]", chr(96))
out = root / f"AUDITS/{prefix}/PROMOTION_RECORD_v1.md"
with out.open("x") as stream:
    stream.write(body)
print(out.relative_to(root), hashlib.sha256(out.read_bytes()).hexdigest())
