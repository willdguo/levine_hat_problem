"""Administrative completion after final promotion, compilation and reader QA.
Expected below one second, under 1 MB; external timeout 15 seconds.
Archives current ledgers exactly; does not edit any proof or audit.
"""
from pathlib import Path
import argparse, hashlib

root=Path("/Users/williamguo/Documents/codex/Levine Hat Problem")
bt=chr(96)
def sha(b): return hashlib.sha256(b).hexdigest()
ap=argparse.ArgumentParser()
ap.add_argument("--qa-path",required=True)
ap.add_argument("--qa-sha256",required=True)
a=ap.parse_args()
qa=root/a.qa_path
assert sha(qa.read_bytes())==a.qa_sha256
assert sha((root/"PROVED.md").read_bytes())=="73697e714514ded85050f630a8af28972bf7fb6a61ca78fa8dcc17ec5f6b3e48"
book=root/"EVIDENCE/FINAL_READER/FINAL_v1/PROOF_BOOK.md"
assert sha(book.read_bytes())=="d649d6d90d69b64efdc7f54cdf1c08c8a0a887e45646da69eabc971bbf52deae"
assert sha((book.parent/"SHA256SUMS.txt").read_bytes())=="a7e257c817c94a180e76cea4e0732f6c0b6a5dd1a89e3e747fe467840d871904"
old_run=(root/"RUN_STATE.md").read_bytes()
old_reg=(root/"REGISTRY.md").read_bytes()
archive=root/"EVIDENCE/PROCESS/COMPLETION_STATE_v1"
archive.mkdir(exist_ok=False)
for n,b in [("RUN_STATE_RS0066_FULL.md",old_run),("REGISTRY_R0034_FULL.md",old_reg)]:
    with (archive/n).open("xb") as f: f.write(b)
run=r"""# Campaign state — completed

Revision: `RS-0067`. State: **completed**. Promoted ledger `P-0018`, registry `R-0035`, unchanged fixed statement `S-0001`, checklist `AC-0009`, failed ledger `F-0005`. All search and verification assignments returned; no work remains active.

Latest user directive:

> Minimize conversation until otherwise instructed. Namely, only report when the all-separated zero-sharp result is promoted, and when the final proof of the original goal lemma is compiled.

## Exact achieved result

Status: **promoted**. `FINAL_ASSEMBLY_v1` proves
\[
\forall\pi\in\mathcal P_4,\quad A_4(\pi)\le171/16,\qquad
A_4(\mathcal P_4)=171/16,\qquad V_2\le57/160.
\]
In particular the full all-separated zero-sharp case is resolved. There is no remaining mathematical dependency, case-coverage or verification-cadence gap.

Exact proof: `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`.
Exact contract SHA256 `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf`.
Complete immutable cadence record: `AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md`, SHA256 `2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720`.
Leakage, hostile audit, complete proof-blind reconstruction and exact comparison all passed; root read every full record, every input manifest and every relevant mathematical text. Thirty-two final bindings matched; checklist `AC-0009` remained unchanged.

The eight direct dependencies and their six graph prerequisites are all at least promoted. `ALL_LOW_CONNECTED_v4` was promoted at `P-0017`, record SHA256 `7f6fa3b1cc4c96704d6f0a50c5b5c800be4d556dcccf2e0b70c640795d1cedd3`. Old failed and nonvalidating candidates remain immutable and are not premises.

## Self-contained compiled delivery

Directory: `EVIDENCE/FINAL_READER/FINAL_v1/`.
Entry point: `PROOF_BOOK.md`, `343673` bytes, SHA256 `d649d6d90d69b64efdc7f54cdf1c08c8a0a887e45646da69eabc971bbf52deae`.
The collection contains fifteen complete proof/contract pairs, both exact dependency-statement bundles, all four required finite computation packages, source/provenance records, reader guide, status index, dependency DAG, thirty-six exact byte segments and complete integrity manifests. There are `115` delivered files totaling `8320948` bytes. No mathematical body was rewritten.

Complete manifest: `SHA256SUMS.txt`, SHA256 `a7e257c817c94a180e76cea4e0732f6c0b6a5dd1a89e3e747fe467840d871904`.
Guide SHA256 `b62283897611d76838f5f58d70a7d83980b0845689c7aae94092765fb432bfae`.
Status index SHA256 `c27bc664ae5e9b8557256c98cb36a9b0a41b16d5fbc0d4c94673e222ef4276bd`.
Excerpt index SHA256 `952f808f547af88112b80b21bdaad699a01a0aa8efada08387fe96eebb080d8b`.

Root read the entire builder and both editorial templates, the actual build log, receipt and displayed reader-status content. Administrative readback is recorded at `@@QA_PATH@@`, SHA256 `@@QA_SHA@@`, with its full input manifest. This is integrity/packaging QA, not new mathematical verification.

The original nonseparated source's five encoding defects are preserved with its exact erratum. Full supporting cadence sets remain in the campaign `AUDITS/`, outside the compact reader distribution; the collection includes exact promotion/attestation provenance and discloses that boundary. It omits no mathematical premise source. No PDF or new mathematical replay is claimed.

Named administrative builder `EVIDENCE/FINAL_READER/build_final_reader_v1.py`, SHA256 `e96a31e5b1247d0c4f2a21efdb6c0ed9f8dfca81a2cdcce18d8d03f708376a12`, completed under a thirty-second external alarm in approximately `0.162` seconds. Log `EVIDENCE/FINAL_READER/FINAL_BUILD_v1.log`. Root binding SHA256 `7153c2bc0c73aaedf4f92615a534cafbf0176655157bd34eda951ed3cbcfe3db`. Do not rerun exclusive promotion or reader builders into their existing destinations.

## External review and goal state

**Cross-family/external audit has not run for the final version or newer dependencies.** Only the exact earlier `P-0004` results have the user's human attestation. No different-family automated nonparticipant is available. Final status is promoted, not independently audited.

Outside-referee priorities, in order: complete local catalogue and nine-seed finite coverage; ambient masks and literal transport with all connected leaves; all-low range/bit identities and six graph estimates; measurable-game matrix specialization. Exact versions and sources are in the reader status index and final promotion record. A later substantive failure retracts the affected exact version and every declared descendant; a missing outside reviewer alone does not retract promotion.

Persistent goal identifier: `01a084d4-e150-7c03-a9a3-4a5b5d1ecaec`.
Persistent goal state: active pending the immediate final `update_goal(complete)` tool acknowledgement.
Completion condition: a complete proof or refutation of the exact statement has reached promoted status after the full verification cadence. That condition and the requested self-contained compilation are satisfied.

## Durable histories and fixed conventions

Current pre-completion state and registry are preserved byte exactly under `EVIDENCE/PROCESS/COMPLETION_STATE_v1/`: `RUN_STATE_RS0066_FULL.md` SHA256 `@@OLD_RUN@@`, `REGISTRY_R0034_FULL.md` SHA256 `@@OLD_REG@@`. They include all assignments, exact earlier return hashes and archive links. The earlier full histories and source/computation inventories remain under `EVIDENCE/PROCESS/COMPACT_CHECKPOINT_v1/` and the archived registries. No history or failed version was deleted.

Source inputs `PROOF_WEAK/` and `proof_weak.pdf` were present. Branch remains `research`; `main` was not modified, merged or pushed. No source proof, mathematical program, compiler or replay was run in this final continuation; new operations were proof reasoning, verification roles, immutable records and administrative hashing/assembly.

Original independent-search baselines are fixed at `AC-0001`, `F-0001` and `P-0001` with their route-filtered snapshots. All eight surviving search families earned two independent-wave credits; the separately obstructed `CUT_FOURIER` family remains closed. Completion adds no wave credit and does not validate historical incomplete routes. Current route states are recorded in `REGISTRY.md`.

The fixed `STATEMENT.md` is unchanged, including its historical conjecture label. Current status belongs to `PROVED.md` and exact promotion records. All future mathematical edits require new immutable versions and the complete cadence. No further campaign work is scheduled.
""".replace("`",bt).replace("@@QA_PATH@@",a.qa_path).replace("@@QA_SHA@@",a.qa_sha256).replace("@@OLD_RUN@@",sha(old_run)).replace("@@OLD_REG@@",sha(old_reg))
rows=[line for line in old_reg.decode().splitlines() if line.startswith("| ")]
assert len(rows)==10
newrows=[]
for line in rows:
    cells=line.split("|")
    name=cells[1].strip().strip(bt)
    if name in ("INCIDENCE","LOCAL_STRUCTURE","PREFIX_EXTENSION"):
        cells[3]=" None for the stated numerical theorem or its final assembly; exact final result promoted at P-0018. "
        cells[5]=" No further campaign search; optional outside review of the exact promoted proofs. "
        cells[9]=cells[9].rstrip()+"; "+bt+"AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md"+bt+" "
        cells[10]=" No current stall; successful route work is paused because the campaign is completed. "
        cells[11]=" paused "
        line="|".join(cells)
    newrows.append(line)
reg=r"""# Approach registry — campaign completed

Revision: `R-0035`, state `RS-0067`, promoted ledger `P-0018`. Fixed `S-0001`, `AC-0009` and `F-0005` are unchanged.

The exact campaign theorem has status **promoted**: every partition satisfies \(A_4(\pi)\le171/16\), the unrestricted optimum equals \(171/16\), and \(V_2\le57/160\). The all-separated zero-sharp case and all final mathematical/cadence dependencies are resolved. No new outside audit has run. Exact final record `AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md`, SHA256 `2dee15d5f93d9611e41e84f5d5bdc2fd424cf8d1a8ac0d9983b95dee9bb2d720`.

The successful route work below is paused because the campaign is completed; it is neither stalled nor closed by obstruction. Historical method failures and unresolved stronger auxiliary routes retain their honest prior statuses. The only closed route remains closed by its exact promoted counterexample. No pending agent or unreturned assignment remains. Counts and maturity are unchanged.

@@ROWS@@

Complete previous registry: `EVIDENCE/PROCESS/COMPLETION_STATE_v1/REGISTRY_R0034_FULL.md`, SHA256 `@@OLD_REG@@`. It preserves every old exact claim/gap/evidence row, full computation-ledger archive links, failed-run disposition and novelty condition. `FAILED.md` remains append-only and unchanged. All campaign evidence and protocol failures remain available; final success does not promote unrelated incomplete claims.

Self-contained final reader collection: `EVIDENCE/FINAL_READER/FINAL_v1/`, entry `PROOF_BOOK.md` SHA256 `d649d6d90d69b64efdc7f54cdf1c08c8a0a887e45646da69eabc971bbf52deae`. Named administrative final promotion staging/freezing is `EVIDENCE/PROCESS/final_p0018_v1.py`; administrative reader builder and bound source/log/output are recorded in `RUN_STATE.md`. Those completed operations performed no mathematical computation and confer no search-wave credit.

Latest user directive remains: report only the promoted all-separated zero-sharp result and the compiled final proof. Both requested milestones have been reached.
""".replace("`",bt).replace("@@ROWS@@","\n".join([newrows[0],"|---|---|---|---|---|---|---|---|---|---|---|"]+newrows[1:])).replace("@@OLD_REG@@",sha(old_reg))
for path,data in [("RUN_STATE.md",run.encode()),("REGISTRY.md",reg.encode())]:
    (root/path).write_bytes(data)
    with (archive/("COMPLETED_"+path)).open("xb") as f:f.write(data)
print("Campaign state completed; awaiting immediate goal-tool acknowledgement.")
print("RUN SHA256",sha(run.encode()))
print("REGISTRY SHA256",sha(reg.encode()))
