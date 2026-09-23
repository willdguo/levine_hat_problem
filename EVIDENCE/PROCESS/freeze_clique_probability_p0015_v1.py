"""Administrative hash binding and exclusive record creation; no mathematical run."""
from pathlib import Path
import hashlib
root = Path(__file__).resolve().parents[2]
prefix = "INC_CLIQUE_PROBABILITY_v1"
checks = {
    "STATEMENT.md": "e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
    "AUDIT_CHECKLIST.md": "00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200",
}
candidate = {
    "CANDIDATE_PROOF_v1.md": "012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06",
    "CLAIM_CONTRACT_v1.md": "d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f",
    "PREAUDIT_BRIEF_v1.md": "d9b68517aa1a0fb6b434f11b471ef0bb10161df07a488b99f7801ae8e9d40ce1",
    "INPUT_MANIFEST_v1.md": "92b0adfa2f0a351e307352f9e729a0052c257216653062189fda46a2cc3602f2",
}
audit = {
    "LEAKAGE_v1.md": "f7da5aa2f8dcd2588e4e8e3845a65c9501b285c180706566e937e480b3a562a3",
    "LEAKAGE_INPUT_MANIFEST_v1.md": "88f45d175ed77d4a7688ecc664b86773aee40648155e93c147967650e86a3093",
    "HOSTILE_v1.md": "5c9f4ad81cd9f2f4c1ee4e29d0a209472477554565b76471ef4c8601f74ee533",
    "HOSTILE_INPUT_MANIFEST_v1.md": "774d745aa25032628b885203bc6c1a5f0b0e2cfe3a395d7884870ca1b36b5474",
    "RECONSTRUCTION_v1.md": "17bb35ebf45d9966eaff0253228d172a5b739c8bd756920c750b25ce0cce70e4",
    "RECONSTRUCTION_INPUT_MANIFEST_v1.md": "d634a6430dfef12f6563d404beac5a19a6643e9ced224c218724697337886c7a",
    "COMPARISON_v1.md": "9605b11c0abe3496d80d1888e295650139c29a36af2b6e369046708000bfd05f",
    "COMPARISON_INPUT_MANIFEST_v1.md": "a09f40644cbf95cefe8616bc4a796f48b822a674a143fead5fba69f6b56410e3",
}
checks.update({f"CANDIDATES/{prefix}/{p}": h for p,h in candidate.items()})
checks.update({f"AUDITS/{prefix}/{p}": h for p,h in audit.items()})
for p,h in checks.items():
    actual = hashlib.sha256((root/p).read_bytes()).hexdigest()
    if actual != h:
        raise ValueError((p,actual,h))
body = r"""# Promotion record — [BT]INC_CLIQUE_PROBABILITY_v1[BT]

Status: **promoted**, recorded at [BT]P-0015[BT] on 2026-09-14. Promoted dependencies: none.

For every connected simple fifteen-edge graph on \(C=7,8,9\) vertices, every bijective labelling by \(\mathbb F_2^4\setminus\{0\}\), and the original independent uniform vertex bits, let \(K\) count its actual four-cliques. The probability \(p\) that the crossing-frequency support is contained in none of the affine sets \(Q_z=\{a:a\cdot z=1\}\), for \(z\ne0\), is at least \((41-K)/64,(59-K)/128,(120-2K)/256\), respectively. The empty support is good; no further bound on \(K\) is assumed.

Root read the entire exact candidate proof, contract, accepted brief, author manifest, and all four completed cadence records and their complete input manifests. Leakage version 1 passed. Hostile version 1 passed all applicable checks with explicit dispositions for all thirty-eight items of [BT]AC-0009[BT]. The original isolated reconstruction context produced a complete argument without any additional mathematical inputs. Exact comparison version 1 passed after checking every step and mapping the same cut families, original law, component classification and exceptional four-clique injection.

The reconstruction refines some small-cut counts. The comparator explicitly establishes that its optional three-vertex uniqueness is unnecessary for the contracted bound, its seven-vertex table implies the candidate's nonsingleton estimate, and its stronger nine-vertex residual estimate implies the candidate's estimate. Both arguments use the accepted component/small-cut mechanism; no changed dependency or unproved global compatibility claim validates this result.

All bindings below were rehashed unchanged. The hostile checklist is still [BT]AC-0009[BT]; no supplement is required. No mathematical computation is a proof premise. No earlier candidate's verdict transfers. The exact version is recorded in [BT]PROVED.md[BT]; every old artifact remains immutable.

All six graph dependencies of the forthcoming connected-all-low theorem are now promoted. Their application and that theorem's full cadence, followed by the final assembly cadence, remain required. The campaign goal is incomplete.

**Cross-family or external human audit has not run for this version.** Outside-referee priorities: original two-to-one cut normalization; exact subtraction of globally charged small cuts; exhaustive seven-edge component classification; injection using the actual six frequency labels of a four-clique.

## Exact bindings

| Input | SHA256 |
|---|---|
"""
body += "\n".join(f"| [BT]{p}[BT] | [BT]{h}[BT] |" for p,h in checks.items())+"\n"
body = body.replace("[BT]",chr(96))
stage = root/"EVIDENCE/PROCESS/clique_probability_p0015_promotion_stage_v1.md"
final = root/f"AUDITS/{prefix}/PROMOTION_RECORD_v1.md"
if not stage.exists():
    with stage.open("x") as f:
        f.write(body)
    print(stage.relative_to(root))
elif stage.read_text() == body:
    with final.open("x") as f:
        f.write(body)
    print(final.relative_to(root),hashlib.sha256(final.read_bytes()).hexdigest())
else:
    raise ValueError("Stage differs")
