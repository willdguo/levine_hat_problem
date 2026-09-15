"""Administrative adoption only; no mathematical computation.
Runtime: linear in under 0.3 MB, expected below one second.
Run with the command's bounded execution wrapper; never repeat after success.
"""
from pathlib import Path
import hashlib

root = Path("/Users/williamguo/Documents/codex/Levine Hat Problem")
stage = root / "EVIDENCE/PROCESS/COMPACT_CHECKPOINT_v2"
out = root / "EVIDENCE/PROCESS"
expected = {
    "STAGED_RUN_STATE.md": "1d7fcfdf5db6e04aad7294b3263b4a4b0bd56c86b3030c00c97f94afe49181a0",
    "STAGED_REGISTRY.md": "15264314e3608337f8343fdd32c2a42a973b873de24c297ffb6a23df6d9e62a9",
}
texts = {}
for name, digest in expected.items():
    data = (stage / name).read_bytes()
    assert hashlib.sha256(data).hexdigest() == digest, name
    texts[name] = data.decode()
assert (root / "REGISTRY.md").read_bytes() == (out / "COMPACT_CHECKPOINT_v1/REGISTRY_R0031_FULL.md").read_bytes()
live_run = (root / "RUN_STATE.md").read_bytes()
assert live_run.decode().startswith("# Campaign state\n\nRevision: RS-0061\n")
run = texts["STAGED_RUN_STATE.md"]
run = run.replace("# Campaign state — CURRENT administrative draft", "# Campaign state — CURRENT", 1)
run = run.replace("Intended live revision: `RS-0062` with `R-0032`, pending root review/adoption.", "Revision: `RS-0062`, with registry `R-0032`. Root adopted this compact checkpoint after reading both complete staged records and their manifests.", 1)
run = run.replace("No live central file is edited by this draft.", "This current file replaces the repeated historical narrative; the exact full archives and staging records remain immutable.", 1)
run = run.replace("Source baseline: `PROOF_WEAK/` and `proof_weak.pdf`, as supplied, no source edits. Their presence and branch `research` were confirmed in `RS-0057`; this administrative task does not repeat those checks.", "Source baseline: `PROOF_WEAK/` and `proof_weak.pdf`, as supplied, no source edits. Root reconfirmed both inputs and branch `research` during this adoption turn.", 1)
run = run.replace("`PARENT_UPDATE_v1.md`", "`EVIDENCE/PROCESS/COMPACT_CHECKPOINT_v2/PARENT_UPDATE_v1.md`")
run = run.replace("`CONTENT_MAP_v1.md` in that directory", "`EVIDENCE/PROCESS/COMPACT_CHECKPOINT_v1/CONTENT_MAP_v1.md`")
run += "\n## Root adoption and subsequent actual returns\n\nRoot reread the fixed statement, complete current checklist, failed ledger, promoted ledger, process lessons, both complete compact stages and all checkpoint metadata. All eight version-1 checkpoint integrity checks passed. Root read the complete single-double proof, contract, brief and author manifest and the exact all-low version-3 comparison and input manifest; the comparison is NONVALIDATING for a mechanism change, with no mathematical counterexample. The root also reread the entire final preparation draft version 5 and its full author manifest and freeze plan.\n\nThe single-double reconstruction returned and root read its complete argument and manifest: `AUDITS/INC_SINGLE_DOUBLE_v1/RECONSTRUCTION_v1.md`, SHA256 `8086f8b44c7c982f260e17f644cd67f48145f6305d26aba9fe8535c212dbe176`; manifest SHA256 `a71b8e27169b769f1d80ee025930a14e3f8a11c9270bafc87281cd6a22d4d050`. Its status is **candidate**. Fresh `compare_single_double` receives only the exact seven allowed statement, candidate-package and reconstruction inputs, with no prior verdicts. Current active workers: `hostile_single_double`, `compare_single_double`, and proof-author `factor_all_low`. The administrator and reader-plan author completed. The reader plan returned and awaits root read. No theorem status is advanced by these administrative updates. Goal remains active/incomplete.\n\nThe latest outside-referee preparation is `ROUTES/PREFIX_EXTENSION/OUTSIDE_REFEREE_PRIORITIES_DRAFT_v2.md`, replacing the prospective plan only, with no promoted mathematical claim. No mathematical program, compiler, replay, or web search ran during this adoption.\n"
reg = texts["STAGED_REGISTRY.md"]
reg = reg.replace("# Approach registry — CURRENT administrative draft", "# Approach registry — CURRENT", 1)
reg = reg.replace("Intended live revision: `R-0032` with `RS-0062`, pending root review/adoption.", "Revision: `R-0032`, with state `RS-0062`. Root adopted both fully reviewed compact stages.", 1)
reg = reg.replace("No live central file is edited.", "Historical full ledgers and exact staged inputs remain immutable.", 1)
reg = reg.replace("`STAGED_RUN_STATE.md`", "`RUN_STATE.md`")
reg = reg.replace("`PARENT_UPDATE_v1.md`", "`EVIDENCE/PROCESS/COMPACT_CHECKPOINT_v2/PARENT_UPDATE_v1.md`")
reg += "\nRoot adoption update: the complete single-double reconstruction and its manifest were read; fresh exact comparison is active and the hostile audit is finalizing. The precise current roster and exact bindings are in `RUN_STATE.md` `RS-0062`. The extraction remains **candidate**, with no transferred verdict. Reader-plan preparation returned; no final reader build or score promotion has occurred.\n"
run = run.replace("`", chr(96))
reg = reg.replace("`", chr(96))
with (out / "RS0062_PRE_ADOPTION_RUN_v1.md").open("xb") as f:
    f.write(live_run)
for name, data in (("RS0062_ADOPTED_RUN_v1.md", run.encode()), ("R0032_ADOPTED_REGISTRY_v1.md", reg.encode())):
    with (out / name).open("xb") as f:
        f.write(data)
(root / "RUN_STATE.md").write_text(run)
(root / "REGISTRY.md").write_text(reg)
for name in ("RUN_STATE.md", "REGISTRY.md"):
    data = (root / name).read_bytes()
    print(name, len(data), hashlib.sha256(data).hexdigest())
