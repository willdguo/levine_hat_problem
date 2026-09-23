"""Administrative promotion after complete root reads; no mathematical execution.
Linear in less than 0.5 MB; expected below one second; external alarm 15 seconds.
"""
from pathlib import Path
import hashlib, re

root = Path("/Users/williamguo/Documents/codex/Levine Hat Problem")
stage = root / "EVIDENCE/PROCESS/ALL_LOW_P0017_PROMOTION_STAGE_v1.md"
data = stage.read_bytes()
assert hashlib.sha256(data).hexdigest() == "7f6fa3b1cc4c96704d6f0a50c5b5c800be4d556dcccf2e0b70c640795d1cedd3"
bt = chr(96)
rows = []
for line in data.decode().splitlines():
    if not line.startswith("| "):
        continue
    cells = re.findall(bt+"([^"+bt+"]+)"+bt, line)
    if not cells or not re.fullmatch("[0-9a-f]{64}", cells[-1]):
        continue
    prefix = "CANDIDATES/ALL_LOW_CONNECTED_v4/" if line.startswith("| Candidate") else "AUDITS/ALL_LOW_CONNECTED_v4/" if line.startswith("| Audit ") else ""
    path, digest = prefix+cells[0], cells[-1]
    assert hashlib.sha256((root/path).read_bytes()).hexdigest() == digest, path
    rows.append((path,digest))
assert len(rows) == len(set(p for p,d in rows)) == 27
assert rows[0][0] == "STATEMENT.md" and rows[1][0] == "AUDIT_CHECKLIST.md"
proved = (root/"PROVED.md").read_text()
assert "Revision: [BT]P-0016[BT].".replace("[BT]",bt) in proved
assert hashlib.sha256(proved.encode()).hexdigest() == "0c22ce92e43137b7dcf4f42b66dfc995aa67b9e129f6198b8aaf2df00222e5ec"
entry = r"""

## [BT]ALL_LOW_CONNECTED_v4[BT]

Status: **promoted**. Every all-separated partition of the thirty fixed tokens with connected original class multigraph and all fifteen actual local scores at most \(5\) satisfies \(A_4(\pi)\le171/16\). All original independent class bits, sixteen rows, local class disappearances, orientations and multiplicities are included. There is no additional class-count hypothesis.

Exact proof [BT]CANDIDATES/ALL_LOW_CONNECTED_v4/CANDIDATE_PROOF_v4.md[BT], SHA256 [BT]25502d50a68e872745844647bec830ba08ebe950ead0f06830108865d9627a33[BT]; exact contract in that directory, SHA256 [BT]3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45[BT]. The six exact promoted dependencies are [BT]INC_SINGLE_DOUBLE_v1[BT], [BT]INC_CLIQUE_BOUND_v1[BT], [BT]INC_RANK_NINE_TREE_v1[BT], [BT]INC_SPARSE_SHORT_CYCLES_v1[BT], [BT]INC_DENSE_SUPPORT_v1[BT] and [BT]INC_CLIQUE_PROBABILITY_v1[BT]. No punctured or earlier all-low version is a dependency.

Full fresh leakage, hostile audit at unchanged [BT]AC-0009[BT], complete proof-blind reconstruction and exact comparison passed. Root read all full records and input manifests and rehashed all twenty-seven bindings. Immutable promotion record: [BT]AUDITS/ALL_LOW_CONNECTED_v4/PROMOTION_RECORD_v1.md[BT], SHA256 [BT]7f6fa3b1cc4c96704d6f0a50c5b5c800be4d556dcccf2e0b70c640795d1cedd3[BT].

This removes the connected all-low premise from the prepared final assembly. The full none-sharp all-separated result and universal optimum still require the final assembly's own cadence.

**Cross-family/external audit has not run.** Outside-referee priorities: original-bit local marginals and complementation; the pointwise unit loss on the assignment-dependent plane; exact exhaustive application of the six graph premises.
""".replace("[BT]",bt)
assert "\n## [BT]ALL_LOW_CONNECTED_v4[BT]".replace("[BT]",bt) not in proved
new = proved.replace("Revision: [BT]P-0016[BT].".replace("[BT]",bt),"Revision: [BT]P-0017[BT].".replace("[BT]",bt),1)
new = new.replace("Both score assemblies still need their own full cadences; the exact campaign target remains unresolved.","The connected all-low theorem is now promoted; the complete final assembly still needs its own cadence and the exact campaign target remains unresolved.",1)+entry
dest = root/"AUDITS/ALL_LOW_CONNECTED_v4/PROMOTION_RECORD_v1.md"
with dest.open("xb") as f:
    f.write(data)
(root/"PROVED.md").write_text(new)
print("All 27 bindings unchanged; AC-0009 unchanged.")
print("Promotion SHA256",hashlib.sha256(dest.read_bytes()).hexdigest())
print("PROVED SHA256",hashlib.sha256(new.encode()).hexdigest())
