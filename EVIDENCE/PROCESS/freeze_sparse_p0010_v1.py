"""Administrative record creation only; no mathematical computation."""
from pathlib import Path
import hashlib

root = Path(__file__).resolve().parents[2]
prefix = "INC_SPARSE_SHORT_CYCLES_v1"
inputs = ["STATEMENT.md", "AUDIT_CHECKLIST.md"]
inputs += [f"CANDIDATES/{prefix}/{name}" for name in
           ("CANDIDATE_PROOF_v1.md", "CLAIM_CONTRACT_v1.md", "PREAUDIT_BRIEF_v1.md", "INPUT_MANIFEST_v1.md")]
inputs += [f"AUDITS/{prefix}/{name}" for name in
           ("LEAKAGE_v1.md", "LEAKAGE_INPUT_MANIFEST_v1.md", "HOSTILE_v2.md",
            "HOSTILE_INPUT_MANIFEST_v2.md", "RECONSTRUCTION_v1.md", "RECON_INPUT_MANIFEST_v1.md",
            "COMPARISON_v1.md", "COMPARISON_INPUT_MANIFEST_v1.md")]
hashes = {p: hashlib.sha256((root / p).read_bytes()).hexdigest() for p in inputs}
checks = {
    "AUDIT_CHECKLIST.md": "00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200",
    f"CANDIDATES/{prefix}/CANDIDATE_PROOF_v1.md": "2dc592192e409f861e8b710cb9a1efe156912b4a3a2b5632b916703bbd917869",
    f"CANDIDATES/{prefix}/CLAIM_CONTRACT_v1.md": "9a9f85084125db86167d205fbb7dd27941bd531fa7e8c3b618cb8353e5d9bc43",
    f"AUDITS/{prefix}/HOSTILE_v2.md": "cd503ab5f520fb14c38b87c2606c1d807e6191978ebaf73acbd9c3688d5f3214",
    f"AUDITS/{prefix}/RECONSTRUCTION_v1.md": "238392cdb544bac94a8324ce0ac85db948feeff480867e8c1ebc8b7933ed8358",
    f"AUDITS/{prefix}/COMPARISON_v1.md": "0059a53386e7275b1e1a55a121465b8d736698a4ce785eb1f3eeb74c3fef4926",
}
for p, expected in checks.items():
    assert hashes[p] == expected, p
body = r"""# Promotion record — [BT]INC-SPARSE-SHORT-CYCLES-001[BT] version 1

Status: **promoted**. Recorded on 2026-09-14.

The exact claim is the contract below: every loopless fifteen-edge multigraph with no isolated vertices, at least fourteen unordered endpoint pairs, and \(|W|-\kappa\geq10\), under any bijection of its edges with the nonzero frequencies of \(\mathbb F_2^4\), has original-cut probability at least \(13/32\) of being contained in none of the fifteen affine sets \(Q_z\). Disconnected graphs and the possible unique doubled pair are included. Promoted dependencies: none.

This new candidate embeds the short-graph-cycle counting argument. The earlier [BT]INC_SPARSE_CYCLE_v1[BT] had a nonvalidating comparison because its reconstruction replaced the sum-free mechanism; that verdict remains in force. No verdict transfers from the earlier candidate. This exact new version completed its own fresh leakage check, hostile audit, blind reconstruction, and comparison.

Root read the complete proof, contract, accepted brief, all selected verification records and their input manifests. The new reconstruction proves the same short-support estimate by the same triangle-counting mechanism, followed by the same exact frequency incidence and original-bit probability count. The comparator explicitly mapped every object and mechanism and passed. The hostile audit covers all thirty-eight items of [BT]AC-0009[BT], whose hash remains current; no supplement is needed. Its version 2 restores damaged LaTeX serialization only, with the original version 1 preserved and its change record bound below. No mathematical execution is a premise.

The exact candidate is therefore verifier-backed and is recorded in [BT]PROVED.md[BT] as promoted. This removes the sparse-graph probability dependency from the future all-low theorem. It does not assert the score bound for graphs outside the contract or resolve the campaign target.

**Cross-family or external human audit has not run for this version.** Outside-referee priorities: the doubled-pair count of short even edge sets; the cycle-vector and frequency-hyperplane incidence identity; the use of the original independent bits with locally isolated vertices.

## Exact bindings

| Input | SHA256 |
|---|---|
""".replace("[BT]", "[BT]")
body += "\n".join(f"| [BT]{p}[BT] | [BT]{hashes[p]}[BT] |" for p in inputs) + "\n"
body = body.replace("[BT]", chr(96))
out = root / f"AUDITS/{prefix}/PROMOTION_RECORD_v1.md"
with out.open("x") as stream:
    stream.write(body)
print(out.relative_to(root), hashlib.sha256(out.read_bytes()).hexdigest())
