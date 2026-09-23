"""Administrative promotion freeze, only after root's complete mathematical reads.
Runtime linear in under 0.3 MB, expected below one second; use 15-second alarm.
"""
from pathlib import Path
import hashlib, re

root = Path("/Users/williamguo/Documents/codex/Levine Hat Problem")
stage = root / "EVIDENCE/PROCESS/SINGLE_DOUBLE_P0016_PROMOTION_STAGE_v1.md"
text = stage.read_text()
assert hashlib.sha256(stage.read_bytes()).hexdigest() == "69569c8f66198dcd95b97604a65920707d6615eda757481dc77687a8a98b0a92"
bt = chr(96)
rows = []
for line in text.splitlines():
    if not line.startswith("| "):
        continue
    cells = re.findall(bt+"([^"+bt+"]+)"+bt, line)
    if not cells or not re.fullmatch("[0-9a-f]{64}", cells[-1]):
        continue
    prefix = "CANDIDATES/INC_SINGLE_DOUBLE_v1/" if line.startswith("| Candidate") else "AUDITS/INC_SINGLE_DOUBLE_v1/" if line.startswith("| Audit ") else ""
    path, digest = prefix+cells[0], cells[-1]
    assert hashlib.sha256((root/path).read_bytes()).hexdigest() == digest, path
    rows.append((path,digest))
assert len(rows) == 14 and len(set(p for p,d in rows)) == 14
assert rows[0][0] == "STATEMENT.md" and rows[1][0] == "AUDIT_CHECKLIST.md"
proved = (root/"PROVED.md").read_text()
assert "Revision: [BT]P-0015[BT].".replace("[BT]",bt) in proved
entry = r"""

## [BT]INC_SINGLE_DOUBLE_v1[BT]

Status: **promoted**. Every finite connected loopless fifteen-edge graph with exactly fourteen unordered endpoint pairs and any bijective labelling by \(\mathbb F_2^4\setminus\{0\}\) has original independent-vertex-bit support contained in none of the sets \(Q_z=\{a:a\cdot z=1\}\), \(z\ne0\), with probability at least \(3/8\). The empty support is good. No score, orientation, degree or additional vertex-count hypothesis is imposed. Promoted dependencies: none.

Exact proof [BT]CANDIDATES/INC_SINGLE_DOUBLE_v1/CANDIDATE_PROOF_v1.md[BT], SHA256 [BT]945e880c50b54dd0282c3fd4ccd495684d4f760c110153528bf1f9befc5a0d0c[BT]; exact contract in that directory, SHA256 [BT]db8b812b82ed0ef3aaa729de83ab932e9cdfae1abb70af40335f32c6d771b178[BT]. Full fresh leakage, hostile audit at unchanged [BT]AC-0009[BT], complete proof-blind reconstruction and exact comparison passed. Root read all complete records and rehashed all bindings. Full immutable record: [BT]AUDITS/INC_SINGLE_DOUBLE_v1/PROMOTION_RECORD_v1.md[BT].

This removes the single-double dependency from the replacement all-low proof. The previous all-low version-3 comparison remains NONVALIDATING; neither that score theorem nor the final target is promoted by this auxiliary result.

**Cross-family/external audit has not run.** Outside-referee priorities: seven-edge rank, four containing normals, both quotient membership cases, and exact original-assignment counting.
""".replace("[BT]",bt)
assert "\n## [BT]INC_SINGLE_DOUBLE_v1[BT]".replace("[BT]",bt) not in proved
new_proved = proved.replace("Revision: [BT]P-0015[BT].".replace("[BT]",bt),"Revision: [BT]P-0016[BT].".replace("[BT]",bt),1)+entry
destination = root/"AUDITS/INC_SINGLE_DOUBLE_v1/PROMOTION_RECORD_v1.md"
with destination.open("xb") as f:
    f.write(stage.read_bytes())
(root/"PROVED.md").write_text(new_proved)
print("All 14 bound inputs unchanged; checklist AC-0009.")
print("Promotion SHA256",hashlib.sha256(destination.read_bytes()).hexdigest())
print("PROVED SHA256",hashlib.sha256(new_proved.encode()).hexdigest())
