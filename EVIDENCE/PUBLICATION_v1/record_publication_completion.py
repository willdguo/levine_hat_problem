"""Record publication completion and the user's audit attestation.
Administrative text/hashing only; expected <1 second; hard alarm 10 seconds.
"""
from pathlib import Path
import hashlib,json,signal
signal.alarm(10)
root=Path(__file__).resolve().parents[2]
ev=root/'EVIDENCE/PUBLICATION_v1'
receipt=json.loads((ev/'PUBLICATION_RECEIPT_v1.json').read_text())
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(root/'PROOF/SHA256SUMS.txt')==receipt['manifest_sha256']
proved=root/'PROVED.md'
before=proved.read_bytes()
assert hashlib.sha256(before).hexdigest()=='73697e714514ded85050f630a8af28972bf7fb6a61ca78fa8dcc17ec5f6b3e48'
assert (ev/'work/PROVED_P0018_before_publication.md').read_bytes()==before
run=root/'RUN_STATE.md'
with (ev/'work/RUN_STATE_RS0068_before_publication.md').open('xb') as f:f.write(run.read_bytes())
text=before.decode()
start=text.index('Revision: ')
end=text.index('\n\n## Admitted supplied-source dependencies',start)
text=text[:start]+"""Revision: `P-0019`. Every exact result already promoted in `P-0018` now has status **independently audited**, under the user's explicit publication-request attestation: “You may assume I have manually checked all the promoted results awaiting human/external audits.” Authority and exact source bindings: `AUDITS/EXTERNAL_HUMAN_P0018_v1.json`. This advances the audit status of existing versions only; no proof body, contract or dependency changed. Earlier progress and outstanding-audit descriptions below are historical and superseded by this revision. Future substantive versions do not inherit this attestation.

The exact final theorem and all fourteen required prerequisites are included as complete LaTeX arguments in `PROOF/`, with its compiled PDF and four necessary computation supplements. `PROOF/provenance/SOURCE_MAP.json` records the exact mathematical versions; `PROOF/provenance/PUBLICATION_VALIDATION.json` records editorial fidelity, replay, compilation and layout validation. Publication translation is not a new mathematical claim."""+text[end:]
count=text.count('Status: **promoted**.')
assert count>0
text=text.replace('Status: **promoted**.','Status: **independently audited**.')
lines=text.splitlines()
lines=[('Historical pre-attestation note, superseded by `P-0019`: '+s if s.startswith('**Cross-family/external audit has not run') else s) for s in lines]
proved.write_text('\n'.join(lines)+'\n')
run.write_text(r"""# Campaign state — completed

Revision: `RS-0069`. State: **completed**. Ledger `P-0019`; registry `R-0036`; fixed statement `S-0001`; checklist `AC-0009`; failed ledger `F-0005`. All research, verification and publication assignments returned.

## Latest directive and exact result

The user requested a self-contained project-root `PROOF/` publication folder with final LaTeX, compiled PDF, necessary code and certificates, omitting unused approaches. The user also supplied human/external approval of every previously promoted result.

Status: **independently audited**. The exact theorem is \(A_4(\mathcal P_4)=171/16\) and \(V_2\le57/160=0.35625\), for all measurable strategies. The full all-separated zero-sharp case is resolved. The fraction \(171/16\) is the finite optimum, not the probability bound. This continuation performed publication assembly and reproduction, not new research.

The unchanged exact final version is `CANDIDATES/FINAL_ASSEMBLY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `beba89e10579a1a1bf81417d1f64f22b24cfff5734f3710e43d06114fcc11c5f`. Its unchanged cadence record is `AUDITS/FINAL_ASSEMBLY_v1/PROMOTION_RECORD_v1.md`. The current user attestation is `AUDITS/EXTERNAL_HUMAN_P0018_v1.json`; it covers the exact existing versions, including all fifteen versions in the publication dependency closure. No future mathematical edit is covered.

## Completed publication

Delivery: `PROOF/README.md`, `PROOF/main.tex` and the sixty-page `PROOF/main.pdf`. All fifteen operative proofs, the computation appendix, complete necessary source/filter/include chains, exact reference certificates and outputs, build/replay scripts and compact provenance are included.

Exact package receipt: `EVIDENCE/PUBLICATION_v1/PUBLICATION_RECEIPT_v1.json`.
The package contains `85` files totaling `3484808` bytes.
Root manifest SHA256 `4e341e5e9f5e4f325761467db63b836e05b54d75ebdc6a50b04e0e001c137e65`.
Final PDF SHA256 `f17571aed8715e0ca7f6da255b8b40561ad170fffd92f993c130a038773fb547`.
Publication validation SHA256 `47d3302a44672f3ddbaff76cbda3d823a6c8e8301c5bb607cd4a5e9885766ba9`.

Five fresh same-family editorial reviews compared every proof module with its exact original proof and contract. Separate reviewers checked supplement fidelity and publication instructions. All passed. These checks do not replace the original mathematical cadence or the user's human audit.

All four necessary finite stages freshly reproduced with complete exact reference reconciliation in approximately \(155.667\) seconds. Raw evidence remains under `EVIDENCE/PUBLICATION_v1/replay_v1/`; the compact report and complete references are delivered. Tested platform: macOS with system Clang; no untested-platform execution claim is made.

Three LaTeX passes succeeded with no unresolved references, missing glyphs or overflowing boxes. All sixty final pages were rendered and inspected, with additional full-page checks of dense pages and the command appendix. Evidence: `EVIDENCE/PUBLICATION_v1/build_v2/` and `render_v2/`.

Original mathematical proofs, contracts, audits, certificates and the prior reader package remain unchanged. Documented publication edits are typography/prose only. No binary, research archive, unused candidate or build intermediate is delivered.

## Goal, baselines and durable history

Persistent goal identifier: `01a084d4-e150-7c03-a9a3-4a5b5d1ecaec`. Goal state: **complete**; existing acknowledgement: `EVIDENCE/PROCESS/GOAL_COMPLETION_ACK_v1.json`. The completion condition remains a complete proof or refutation of the exact statement reaching promoted status after the full verification cadence. Publication creates no replacement research goal.

Original independent-search baselines remain `AC-0001`, `F-0001` and `P-0001` with their original route-filtered snapshots. Publication earns no search-wave credit. Family states and failed-route history remain in `REGISTRY.md` and `FAILED.md`.

The full preceding state and ledger are preserved at `EVIDENCE/PUBLICATION_v1/work/RUN_STATE_RS0068_before_publication.md` and `PROVED_P0018_before_publication.md`. Earlier archives remain as named there. No historical version was deleted.

Required `PROOF_WEAK/` and `proof_weak.pdf` were present. Branch remains `research`; `main` was not modified, merged or pushed. No further work is scheduled.
""")
with (root/'PROCESS_LESSONS.md').open('a') as f:
    f.write("""
## Publication packaging lessons — `PUBLICATION_v1`

- Keep immutable mathematical originals separate from editable translations, and bind editorial reviews to exact source and output hashes.
- Retain source-generating filters and transitive includes when reducing a supplement; older source names may still be active dependencies.
- Render printed shell commands with text or verbatim macros; path macros may suppress spaces.
- Derive extension checks from the declared inventory. The first seal attempt omitted legitimate `.cert`, `.out` and `.witness` suffixes and stopped before writing publication records. The corrected second script preserved that log and sealed successfully.
""")
record={'operation':'publication completion and supplied human audit status','proof_bodies_changed':False,
        'status_lines_advanced':count,'previous_ledger_sha256':hashlib.sha256(before).hexdigest(),
        'new_ledger_sha256':sha(proved),'new_state_sha256':sha(run),
        'package_manifest_sha256':receipt['manifest_sha256']}
with (ev/'PUBLICATION_STATE_UPDATE_v1.json').open('x') as f:
    json.dump(record,f,indent=2);f.write('\n')
print(json.dumps(record,indent=2))

