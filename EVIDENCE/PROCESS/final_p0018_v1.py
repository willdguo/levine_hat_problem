"""Administrative staging/freezing after root's complete final-cadence reads.
No mathematics executed. Under 1 MB input; expected below one second.
Run each phase under an external 15-second alarm. Never rerun completed phases.
"""
from pathlib import Path
import argparse, hashlib, json

root = Path("/Users/williamguo/Documents/codex/Levine Hat Problem")
bt = chr(96)
def sha(data): return hashlib.sha256(data).hexdigest()
inputs = {
 "STATEMENT.md":"e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020",
 "AUDIT_CHECKLIST.md":"00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200",
}
candidate = {
 "CANDIDATE_PROOF_v1.md":"beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f",
 "CLAIM_CONTRACT_v1.md":"a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf",
 "PREAUDIT_RECONSTRUCTION_BRIEF_v1.md":"1fcf0fad55d5ba6ca0945b186bbb26c6658173f34d5ca4d0eeaa28372197c697",
 "PROMOTED_DEPENDENCIES_v1.md":"a24ba0b58c1ce539b3149f635d07289ad87c3ab11237d4884de722adae1d582d",
 "AUTHOR_INPUT_MANIFEST_v1.md":"0793f00cba54160f14e9e4c192f5c85c9ec4b68108e5cc1dde644265ba4ef56f",
 "PACKAGE_MANIFEST_v1.md":"0b4b04d00f9553bf59448c632f32a9e87a77d89cd07c9ed3fb74528e4d2ceae5",
}
audits = {
 "LEAKAGE_v1.md":"7479a2e6cf4812aa6aa4fd91f9c777b15721504b133dc588524872779ac96fe5",
 "LEAKAGE_INPUT_MANIFEST_v1.md":"6a5720291e9a203ae9d0365e53b91d5b0eff20dbcca9561eb9b3819a318f4642",
 "HOSTILE_v1.md":"83db259a11e3f3a0fe91eec02b347596a04e3784faea92e3ccf67f289ff25c73",
 "HOSTILE_INPUT_MANIFEST_v1.md":"178873232375214816f0d91b5276b54775f2998b5ccfb11f4a9e31ddf319269f",
 "RECONSTRUCTION_v1.md":"14772e0f252f5db8a7e4622c3546376727f580d5d23bf3c02d01c5db3c0a4c7e",
 "RECONSTRUCTION_INPUT_MANIFEST_v1.md":"50c1c6a87c8b481fd985eaa0e1185efb86fb32e376baad126843b05b408e1aa1",
 "COMPARISON_v1.md":"9c515e371b3278076ed7d2b24ce0e981694f40647eab91774643e23d500d59f9",
 "COMPARISON_INPUT_MANIFEST_v1.md":"9917874304964ba1bfe7e6c5df9de4e8015612e1937321db2916cbd2c7334713",
}
inputs.update({"CANDIDATES/FINAL_ASSEMBLY_v1/"+p:h for p,h in candidate.items()})
inputs.update({"AUDITS/FINAL_ASSEMBLY_v1/"+p:h for p,h in audits.items()})
packet_path = "EVIDENCE/FINAL_READER/PREREQUISITE_STATUS_PACKET_v2.json"
packet_data = (root/packet_path).read_bytes()
assert sha(packet_data) == "75f13e4b5c10f095af71b9d7fc7a8a1f3850c8c82741707d3db83828f35d182a"
packet = json.loads(packet_data)
direct = ["LOCAL_HIGH_CATALOGUE_v2","NINE_SEED_EXTENSION_v1","COMPONENT_AVERAGING_v1","ATTAINMENT_v1","P_SELECTED_ONE_001_v2","P_SLE14_001_v1","BALANCED_MATRIX_BOUND_v1","ALL_LOW_CONNECTED_v4"]
premises = {p["premise_id"]:p for p in packet["premises"]}
for pid in direct:
    p = premises[pid]
    assert p["current_status"] in ("promoted","independently audited")
    c=p["contract"]; inputs[c["original_repository_relative_path"]]=c["sha256"]
    r=p["promotion_record_binding"]; inputs[r["repository_relative_path"]]=r["sha256"]
inputs["AUDITS/EXTERNAL_HUMAN_P0004_v1.md"]="5b8de936071b3675275c4adf0c03715b097d6a7b11bd478ed091148bc2a74c87"
assert len(inputs)==32
for p,h in inputs.items():
    assert sha((root/p).read_bytes())==h, p
table="\n".join("| "+bt+p+bt+" | "+bt+h+bt+" |" for p,h in inputs.items())
record=r"""# Promotion record — FINAL-ASSEMBLY-001 version 1

Status: **promoted**, recorded at `PROVED.md` revision `P-0018`.

The exact contracted result is proved on the fixed `S-0001` objects:
\[
\forall\pi\in\mathcal P_4,\quad A_4(\pi)\le\frac{171}{16},\qquad
\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16},\qquad
V_2\le\frac{57}{160}.
\]
Every partition of the thirty distinct affine tokens, every original class-bit assignment, all sixteen rows including zero, and every class count are included. This proves in particular the complete all-separated zero-sharp case. The game bound includes all measurable unbounded-coordinate strategies and the stipulated completed-measure versions.

## Exact dependencies and completed cadence

The eight direct dependencies are the exact local high catalogue, nine-seed extension, component averaging, attainment, selected-plane version 2, nonseparated version 1, balanced-matrix, and connected all-low version 4 statements bound below. Their complete statements are in the candidate's exact dependency bundle. All have at least promoted status. The all-low statement's six graph dependencies are already promoted and bound by its included promotion record; none is an unproved premise. No old all-low version or punctured statement is used.

Root read the entire final draft version 5 and every final mathematical difference, the full exact claim contract, no-hint brief, eight-premise statements and both author/package manifests. Root subsequently read the full leakage, hostile audit, proof-blind reconstruction and exact comparison records and every input manifest. The initial combined comparison display was truncated in its middle; the exact missing passage was read separately before this record was prepared.

Fresh leakage PASS verifies the theorem-only contract and exact reproduction in a zero-hint brief. Fresh hostile PASS tests every checklist item through `AC-0009`, with brief-only protocol questions explicitly left to the passed leakage role. Fresh proof-blind reconstruction saw only the fixed statement, exact contract, accepted brief and exact eight statements; it supplies a complete argument for every contracted conclusion.

Fresh exact comparison PASS directly verifies the reconstructed mathematics and maps every object, hypothesis, quantifier, premise and required output. It explicitly matches the combined coordinate transform to the candidate's composed transforms, the same full mask identity and reversal expectation, the literal seed action and global class renaming, the common refinement of the reordered connected cases, the convex reduction, exact attainment and affine-matrix specialization. No changed mechanism, substituted dependency or skipped substantive bridge remains.

All thirty-two bound inputs below were rehashed unchanged. The current checklist is exactly the hostile audit's `AC-0009` revision, so no supplemental audit is needed. Every required check has passed, establishing verifier-backed status for this exact version; this record and the ledger then promote it. Historical candidate headers inside immutable documents remain unchanged.

## Immutable inputs

Paths are repository-relative. The preparation packet is administrative provenance only: `EVIDENCE/FINAL_READER/PREREQUISITE_STATUS_PACKET_v2.json`, SHA256 `75f13e4b5c10f095af71b9d7fc7a8a1f3850c8c82741707d3db83828f35d182a`. Its exact selected dependency contracts and promotion authorities are independently rehashed below.

| Exact input | SHA256 |
|---|---|
@@TABLE@@

## External review and delivery

**Cross-family/external audit has not run for this final version or its new post-`P-0004` dependencies.** Available automated reviewers belong to the producing model family. The human attestation bound above applies only to its expressly listed earlier versions; it does not confer independently audited status on this result. This final version is delivered at **promoted** status.

An outside model or human referee should check, in risk order:

1. The complete local catalogue and all nine seed-extension finite domains, pruning, literal labels and exact certificates.
2. The final ambient mask lift, reversal expectation, inverse action, global class renaming and every connected leaf, including sharp leaves from component averaging.
3. The all-low pointwise range deficit and original shared-bit local marginals, followed by the six exact graph estimates and their full hypotheses.
4. The balanced-matrix measurable-game argument and its exact thirty-column specialization.

A substantive later failure retracts this exact version and every declared descendant; it is not overridden by this record. Outside-review unavailability alone does not retract the promotion.

The mathematical completion condition is now satisfied. The root will compile the self-contained reader collection with all fifteen complete proofs, contracts and required finite sources/certificates before marking the campaign and persistent goal completed. Administrative packaging adds no verification credit.
""".replace("`",bt).replace("@@TABLE@@",table)
stage=root/"EVIDENCE/PROCESS/FINAL_P0018_PROMOTION_STAGE_v1.md"
ap=argparse.ArgumentParser()
ap.add_argument("--freeze",action="store_true")
ap.add_argument("--stage-sha256")
args=ap.parse_args()
if not args.freeze:
    with stage.open("xb") as f: f.write(record.encode())
    print("Stage SHA256",sha(record.encode()))
    print("32 exact bindings unchanged; no final promotion written yet.")
else:
    assert args.stage_sha256 and sha(stage.read_bytes())==args.stage_sha256
    assert stage.read_bytes()==record.encode()
    proved=(root/"PROVED.md").read_text()
    assert sha(proved.encode())=="c21ebc5761c0c7dc5dac39127f8faa3889df7968ecacf29f59d9da8fa5d699ee"
    entry=r"""

## `FINAL_ASSEMBLY_v1` — exact campaign conclusion

Status: **promoted**. For every partition \(\pi\) of the thirty fixed tokens, \(A_4(\pi)\le171/16\); the full optimum is \(A_4(\mathcal P_4)=171/16\), and \(V_2\le57/160\) for all measurable strategies. In particular, the complete all-separated zero-sharp case is resolved, with all original class counts, bits, rows, identifications and actual restrictions.

Exact proof `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`; exact contract SHA256 `a92b32f97f1c24fdbf37b7312387a216572647f782e93d76a4be300eca200aaf`. The eight direct promoted dependencies are local high catalogue v2, nine-seed extension v1, component averaging v1, attainment v1, selected-plane v2, nonseparated v1, balanced-matrix v1 and all-low connected v4, at the exact contract hashes in that package.

Fresh leakage, hostile audit at unchanged `AC-0009`, complete blind reconstruction and exact comparison all passed. Root read every complete record and input manifest, reconciled all thirty-two hashes, and confirmed no added checklist items. Immutable full promotion record: `AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md`, SHA256 `@@PROMOTION@@`. There is no remaining mathematical dependency or verification-cadence gap for this exact result.

**Cross-family/external audit has not run for the final version or its newer dependencies.** Status is promoted, not independently audited. Prioritized outside checks are complete local/seed computational coverage; exact ambient lifts and all leaves; all-low range/bit identities and six graph proofs; and the measurable-game matrix specialization. The earlier human endorsement does not extend to this new version.
""".replace("`",bt).replace("@@PROMOTION@@",args.stage_sha256)
    new=proved.replace("Revision: "+bt+"P-0017"+bt+".","Revision: "+bt+"P-0018"+bt+".",1)
    new=new.replace("The connected all-low theorem is now promoted; the complete final assembly still needs its own cadence and the exact campaign target remains unresolved.","The exact full campaign theorem is now promoted after its complete cadence; the all-separated zero-sharp case, matching optimum and measurable-game conclusion are resolved. Earlier unresolved-status sentences are historical.",1)+entry
    dest=root/"AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md"
    with dest.open("xb") as f: f.write(record.encode())
    (root/"PROVED.md").write_text(new)
    snap=root/"EVIDENCE/FINAL_READER/FINAL_LEDGER_P0018_v1.md"
    with snap.open("xb") as f: f.write(new.encode())
    print("Promoted exact final version; 32 bindings unchanged; AC-0009 unchanged.")
    print("Promotion SHA256",sha(dest.read_bytes()))
    print("Ledger bytes",len(new.encode()),"SHA256",sha(new.encode()))
