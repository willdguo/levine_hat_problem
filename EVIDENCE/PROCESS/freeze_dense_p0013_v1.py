"""Administrative exact bindings and immutable promotion; no mathematical computation."""
from pathlib import Path
import hashlib

root = Path(__file__).resolve().parents[2]
prefix = "INC_DENSE_SUPPORT_v1"
checks = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "AUDIT_CHECKLIST.md": "00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200",
}
candidate = {
    "CANDIDATE_PROOF_v1.md": "4b7f88426b99c7dc0806f2f6f9d9a67185fade10ac2f41891a26509595bc948c",
    "CLAIM_CONTRACT_v1.md": "3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90",
    "PREAUDIT_BRIEF_v1.md": "d59f2780d15dd34f458e440d282685865efcfe1738bcca0681480ab77d319f43",
    "INPUT_MANIFEST_v1.md": "9c3cb43ff694bfab13d8635bda46a66d66dd8566fb96a4ec9527b105872ea9d0",
}
audit = {
    "LEAKAGE_v1.md": "c74ee584c0beef45de478ba13e7997cdf28a7227dbf87a209425ce1b2669dc5f",
    "LEAKAGE_INPUT_MANIFEST_v1.md": "1428e6edc45247457b4e12a55df5fe7ef73e244c365a32c3565279f1c360408b",
    "HOSTILE_v1.md": "94fa74526af50cc214e7c0a31fd71eca33e9d933500c2948e899c1110fc818b9",
    "HOSTILE_INPUT_MANIFEST_v1.md": "cbd8291c09f770533a88811581a816484d07717f5d4f461f5e0ef4545f522bfe",
    "RECONSTRUCTION_v1.md": "539904c5c092f0894d52901a3db37f250dba62ebd2b3e252ad35b357dddb10f3",
    "RECONSTRUCTION_INPUT_MANIFEST_v1.md": "fb86e5b5dc70e04698c0b7d58ac26d861178f140ee97e75b2140115c65d55438",
    "COMPARISON_v2.md": "f9a12c2d80b45c8e3e3d750d2d1c00edddbbd6773d93a304bfaefdd882500fff",
    "COMPARISON_INPUT_MANIFEST_v2.md": "6936763c7a20e6301e98c464d2f1d0429d652eabf1ab6d62b0e580bb49596338",
}
checks.update({f"CANDIDATES/{prefix}/{p}": h for p, h in candidate.items()})
checks.update({f"AUDITS/{prefix}/{p}": h for p, h in audit.items()})
for p, h in checks.items():
    actual = hashlib.sha256((root / p).read_bytes()).hexdigest()
    if actual != h:
        raise ValueError((p, actual, h))
body = r"""# Promotion record — [BT]INC_DENSE_SUPPORT_v1[BT]

Status: **promoted**. Recorded on 2026-09-14 at [BT]P-0013[BT]. Promoted dependencies: none.

For every connected loopless multigraph with fifteen edges labelled bijectively by \(\mathbb F_2^4\setminus\{0\}\), let \(D\) be its crossing-frequency support under the original independent fair vertex bits. If the graph has at most thirteen distinct unordered endpoint pairs or at most six vertices, then the probability that \(D\) is contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), is at least \(3/8\). The empty support is good. Arbitrary multiplicities and label placements are covered; no orientation, sharpness or local-score hypothesis is imposed.

Root fully read the exact proof, theorem contract, accepted brief, author manifest, leakage and input manifest, hostile audit and input manifest, complete blind reconstruction and input manifest, and exact comparison version 2 and input manifest. All four required checks passed. The comparison verifies the same affine triangle-event, repeated endpoint, even-cut-space and last triangle-witness mechanisms on every contracted object. It explicitly proves correspondence of the local parity and witness derivations, rather than equating conclusions alone. No changed dependency or omitted domain case remains.

The hostile audit checked all thirty-eight items of [BT]AC-0009[BT]. That checklist was rehashed unchanged at promotion; no supplement is needed. All exact bindings below passed the administrative hash check. No mathematical computation is a proof premise.

Comparison version 1 and its manifest remain preserved; version 2 restores LaTeX delimiters and records that serialization history without changing the mathematical argument, inputs or verdict. No earlier candidate or failed cadence transfers status. The exact theorem is now recorded in [BT]PROVED.md[BT], removing the dense/multiple-endpoint probability dependency from the future all-low proof. Neither that score theorem nor the full campaign target is promoted by this record.

**Cross-family or external human audit has not run for this version.** Outside-referee priorities: identity and union bounds for the affine triangle events; exhaustion of repeated endpoint classes; the six-vertex even-cut/frequency-space comparison; the adjacent missing/doubled-pair witness and original-bit normalization.

## Exact bindings

| Input | SHA256 |
|---|---|
"""
body += "\n".join(f"| [BT]{p}[BT] | [BT]{h}[BT] |" for p, h in checks.items()) + "\n"
body = body.replace("[BT]", chr(96))
stage = root / "EVIDENCE/PROCESS/dense_p0013_promotion_stage_v1.md"
out = root / f"AUDITS/{prefix}/PROMOTION_RECORD_v1.md"
if not stage.exists():
    with stage.open("x") as stream:
        stream.write(body)
    print(stage.relative_to(root))
elif stage.read_text() == body:
    with out.open("x") as stream:
        stream.write(body)
    print(out.relative_to(root), hashlib.sha256(out.read_bytes()).hexdigest())
else:
    raise ValueError("Staged bytes differ")
