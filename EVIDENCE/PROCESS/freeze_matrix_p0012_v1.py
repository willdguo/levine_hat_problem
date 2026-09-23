"""Administrative exact hashing and immutable promotion record; no mathematical run."""
from pathlib import Path
import hashlib

root = Path(__file__).resolve().parents[2]
prefix = "BALANCED_MATRIX_BOUND_v1"
checks = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "AUDIT_CHECKLIST.md": "00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200",
}
candidate = {
    "CANDIDATE_PROOF_v1.md": "1286f20fb7d0f183080229a88fc30c868534487c40083820dd828f5d73aa3677",
    "CLAIM_CONTRACT_v1.md": "818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a",
    "PREAUDIT_BRIEF_v2.md": "3781680a68168504e3640fcd3b45828a7e236cf9e4325fde4d809070b72528e4",
    "INPUT_MANIFEST_v1.md": "9aa5ee5e0141683376eaef163d1069abe9610aa4ef71b7003d6b0e19e4ecb00e",
}
audit = {
    "LEAKAGE_v2.md": "87e8a0dade8f9fcc4b1ced9b3dd673ca3913c9bc808d374f33963a6d188db175",
    "LEAKAGE_INPUT_MANIFEST_v2.md": "2225ef971a67fcdb2eb73ba04faa66823f123d5865b605aee50f117783107863",
    "HOSTILE_v1.md": "a4cad2251d7b26f32e0190df0ec0674c87493565526ad648e143c311150fba34",
    "HOSTILE_INPUT_MANIFEST_v1.md": "f3ecbcd784640bd8fdbb356731154174491fbea820366e42e8e1afaf96a977da",
    "RECONSTRUCTION_v1.md": "a4fafbe592ba9eaa6d5d2045567aab7ec02efcaebbc3e636229185088eb764f6",
    "RECONSTRUCTION_INPUT_MANIFEST_v1.md": "8c3347938021abcfc387e39c855de38575ba8ba116f5b5ae36ce38fa7ce5dbec",
    "COMPARISON_v1.md": "448da103596b97477f8f4c0898fc96e88037daafcaeaf09f5e410d8726f20028",
    "COMPARISON_INPUT_MANIFEST_v1.md": "e57ecb96c07429980da55087c915716065cfbe71a2c7c0871c28edeb5880e299",
}
checks.update({f"CANDIDATES/{prefix}/{p}": h for p, h in candidate.items()})
checks.update({f"AUDITS/{prefix}/{p}": h for p, h in audit.items()})
for p, h in checks.items():
    actual = hashlib.sha256((root / p).read_bytes()).hexdigest()
    if actual != h:
        raise ValueError((p, actual, h))
body = r"""# Promotion record — [BT]BALANCED_MATRIX_BOUND_v1[BT]

Status: **promoted**. Recorded on 2026-09-14 at [BT]P-0012[BT]. Promoted dependencies: none.

The exact contract proves \(V_2\le n^{-1}\max_{\tau\in\mathcal P_n}A_M(\tau)\) for every positive even \(m\), positive \(n\), and binary \(m\times n\) matrix with distinct labelled columns each containing \(m/2\) ones. Repeated rows, every actual column partition with its original independent fair class bits, every labelled row, all unbounded measurable strategies, completed measures and almost-everywhere strategy versions are included.

Root read the complete exact proof, contract, accepted hint-free brief version 2, author manifest, leakage version 2 and manifest, hostile version 1 and manifest, complete blind reconstruction version 1 and manifest, and comparison version 1 and manifest. All required checks passed. The exact comparison explicitly identifies the player exchange as a measure-preserving relabelling, and finite column summation as the same uniform-column average; it reconstructs every central conditional-class-bit and pointwise-row-maximum step. There is no mechanism bypass or changed dependency. No mathematical computation is a premise.

The original brief version 1 failed leakage; its immutable failure remains. Only the newly accepted hint-free brief version 2 was supplied to this blind reconstruction. No record transfers from the failed boundary check. The hostile audit used all thirty-eight items of [BT]AC-0009[BT]. Root rehashed the unchanged checklist at promotion; no supplemental items exist.

All exact files below were rehashed unchanged by the named administrative script. The exact candidate has completed the required cadence and is recorded in [BT]PROVED.md[BT]. This removes the general measurable-game reduction dependency from the final assembly. It does not prove the required finite numerical bound, and the campaign goal remains incomplete.

**Cross-family or external human audit has not run for this version.** Outside-referee priorities: the conditional original independent class-bit law; the pointwise row-maximum inequality with unbounded strategy indices; null-set strategy versions and product-space integration; the normalization by the number of labelled columns.

## Exact bindings

| Input | SHA256 |
|---|---|
"""
body += "\n".join(f"| [BT]{p}[BT] | [BT]{h}[BT] |" for p, h in checks.items()) + "\n"
body = body.replace("[BT]", chr(96))
out = root / f"AUDITS/{prefix}/PROMOTION_RECORD_v1.md"
with out.open("x") as stream:
    stream.write(body)
print(out.relative_to(root), hashlib.sha256(out.read_bytes()).hexdigest())
