# Local high catalogue — input manifest v2

Status: candidate; author-side manifest for the protocol repair creating `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2`. This manifest is not an input to a proof-blind reconstruction. The existing v1 leakage verdict remains FAIL. No v2 leakage pass or mathematical status change is claimed.

The sole newly authorized external read for this repair was the full immutable v1 leakage verdict. Other inputs were the author's own four frozen v1 package files. The parent instruction authorized precisely this protocol repair, with no mathematical execution, children or new external mathematical reads. The proof and brief were copied before extended revision work. Existing mathematical evidence was not rerun, modified or reread; its complete provenance is retained verbatim below.

## Actual inputs to the v2 repair

| Exact path | SHA256 | Access |
|---|---|---|
| AUDITS/LOCAL_HIGH_CATALOGUE_v1/LEAKAGE_v1.md | adc69e540b5f23c8a14ac0f35874dc5a446658a1132d4f5510c2a58c49b3da3e | Full text and byte digest |
| CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/CANDIDATE_PROOF_v1.md | 73725a3051e48d15ca30c663cb0ad0397345eca05798e253ce272c857c5a9b08 | Copy, version-label substitutions, textual comparison and byte digest |
| CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/CLAIM_CONTRACT_v1.md | e739313d6e4966f43021a5ea6ef87551311015ab06363bfae4b4982abd521ceb | Full text and byte digest |
| CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/PREAUDIT_BRIEF_v1.md | 90f3993b0dc82316eccb24905a5fec7c93a6534e44b2138f0e50355918f11118 | Copy, title-version substitution, textual comparison and byte digest |
| CANDIDATES/LOCAL_HIGH_CATALOGUE_v1/INPUT_MANIFEST_v1.md | 7c6b0501798529c0923103de962991f579fd4da30b27338700e33ea736ab74c1 | Verbatim provenance copy and byte digest |

The v2 proof differs only in its title version and companion-manifest filename references. The v2 brief differs only in its title version. The v2 contract was materially revised to remove the specific proof route, intermediate counts and candidate-evidence details. The exact objections and edits are documented in `VERSION_CHANGE_RECORD_v2.md`, which is also author-side material excluded from the proof-blind package. The v1 package and its failure are preserved unchanged.

Operations were text reads, copies, version-label substitutions, textual comparisons, text searches, artifact edits and SHA256 hashing. No mathematical program, reconstruction, search, execution, correctness audit, child or additional external source was used.

New personal outputs are `CANDIDATE_PROOF_v2.md`, `CLAIM_CONTRACT_v2.md`, `PREAUDIT_BRIEF_v2.md`, `INPUT_MANIFEST_v2.md` and `VERSION_CHANGE_RECORD_v2.md`, all under `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2`. Final exact hashes are supplied in the freeze notice. Only the contract and generic brief are intended as the candidate-specific proof-blind disclosure; the proof, this manifest and the change record retain author-side information. A fresh exact-version leakage check is required before reconstruction.

## Preserved v1 assembly provenance

The remainder of this file is the original v1 input manifest copied verbatim, including its historical status and output descriptions; those descriptions concern the v1 assembly and do not claim that the v2 repair avoided reading the explicitly authorized leakage verdict above.

# Local high catalogue assembly — input manifest v1

Status: candidate packaging record. Mathematical execution during assembly: none. Inputs are restricted by `ROUTES/LOCAL_STRUCTURE/CANDIDATE_ASSEMBLY_BRIEF_v1.md`; no other route, inherited W3 artifact, audit, public source, or mutable root record is an input. This manifest is frozen with the companion proof and contract upon the announced package freeze.

The brief was read first and this manifest and the proof file were saved before extended analysis. Every subsequently read external input and its SHA256 is entered below. Hashing and file packaging are administrative operations; imported mathematical sources were never executed.

| Read input | SHA256 |
|---|---|
| ROUTES/LOCAL_STRUCTURE/CANDIDATE_ASSEMBLY_BRIEF_v1.md (first read) | a386351c9acb70f316da945d28539d56a3ba6aed0d81c8c1cd698c216dfe75bc |
| STATEMENT.md (S-0001) | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W4_v2.md | e8b32bc7720dbc7cd4622cbcb52a182acd1dffea119fc7bb434779614348204b |
| ROUTES/LOCAL_STRUCTURE/SEARCH_DELIVERABLE_W5_v1.md | 0ab235f2cc96c2e59130ab54e6a514e4c9e3248380e5e5ee72f43bf1f04ff532 |
| ROUTES/LOCAL_STRUCTURE/INPUT_MANIFEST_W4_v2.md | 0d0bc47ef0bd117d7e69380ec23acd8d6d1e99802f491d6a34ffa99e03d2dee9 |
| ROUTES/LOCAL_STRUCTURE/INPUT_MANIFEST_W5_v2.md | e4ee05d45f4fe109de5b1819d944cbe5684771ea25091ba7b7a2ffce58216e85 |

The initial combined deliverable read was truncated; targeted subsequent reads supply the missing local sections. References to inherited or other-route inputs within these permitted documents are not followed.

## Personally authored W4/W5 evidence admitted by the brief

Every path in this table is under `EVIDENCE/LOCAL_STRUCTURE`. The sources, runners, plans, certificates, logs and classifier summaries listed here were read in full. A combined read containing the runners was truncated; a later full runner read supplied the missing text. The whole complete-orbit summary was not manually read: its initial totals, orbit identities, original numerators/denominators, orbit sizes and final member digest were inspected by text extraction, and its full byte digest was checked. The two witness payloads were hashed only, without new mathematical processing or a claim of manual record-by-record inspection. The member payload was hashed and searched for the exact U token tuple; its line 20074 was actually read. These distinctions do not alter which full files are pinned.

| Artifact | SHA256 | Assembly access |
|---|---|---|
| W4_high_cycle_classifier_v1.cpp | ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea | Full source text |
| W4_high_cycle_runner_v2.py | 0da542ef63002286fcccda44873c49727e0e36b8233c30ca9188d9e91cc1cf41 | Full runner text |
| W4_high_cycle_execution_plan_v1.md | 10cddd54b1997a0d66dfaecfcdabdc524734cd35755a47b0651ec419daa970e1 | Full plan text |
| W4_high_cycle_execution_plan_v2.md | c4f8411862a7f5b6df1ae0081091c1fbfe6437af0c43566131f502d05a792e37 | Full plan text |
| W4_high_cycle_certificate_v2.json | 20dc65a254561947f7ddb023d866d851345132d1a7379213293b3151a5fd4325 | Full certificate text |
| W4_high_cycle_run_v2.log | 90c413c62f5ef5a5e74684ddbfd45b49c65d8552b2401033c5bd30ecb7172a4a | Full log text |
| W4_high_cycle_summary_v2.json | e3f810a82a60c333f4ed10125768a6116e687f8c2976d6dc4097a9c38a112ee7 | Full summary text |
| W4_high_cycle_witnesses_v2.jsonl | ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94 | Digest only |
| W5_low_cycle_classifier_v1.cpp | 307e17d7570dfa6f1953b2d6bcc6109ed8e23ba0a3a65f4ef50bd894d144f48a | Full source text |
| W5_low_cycle_runner_v1.py | 52960e294d18f38c8ea83f6c67776a95be5a36a3210f198db61317ea14ae49b1 | Full runner text |
| W5_low_cycle_execution_plan_v1.md | b868826689963b4feb06fd89f96be0252e8a5310219dead6168bd0b2a99a7c76 | Full plan text |
| W5_low_cycle_certificate_v1.json | d3316f5212c7709f17cc6e67badb9d0d74e9d18cd16b02c88672e63e32b98b0d | Full certificate text |
| W5_low_cycle_run_v1.log | e4ee90b618d0a9cabb3ce1784db28d0047fda7ea0a609227c76514ae12c7be9d | Full log text |
| W5_low_cycle_summary_v1.json | ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2 | Full summary text |
| W5_low_cycle_witnesses_v1.jsonl | c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42 | Digest only |
| W5_complete_local_orbits_v1.py | 76ed7efd7f32544739af96eda506cb9f4e7a2ec79ba6472bb9c4776496869882 | Full source text |
| W5_complete_local_orbits_runner_v1.py | 320dc915710742b27c02d530d4a4e426d28726b924e505f551c69a86d742ad40 | Full runner text |
| W5_complete_local_orbits_plan_v1.md | 79def5b39d46042f8d309b8ce4c0a7f454353dcf68eb47db5ba6c8246cdeb318 | Full plan text |
| W5_complete_local_orbits_certificate_v1.json | d27926cea9fe9d1fb03f72b27b8728b78e70445654c98fc9ba5ba05b9e172089 | Full certificate text |
| W5_complete_local_orbits_run_v1.log | 7a59d135c5625ff5c7a660a22b76c543cd72224b83ab8957efdf04e457b219f6 | Full log text |
| W5_complete_local_orbit_summary_v1.json | 7f46139a1c9900dab38d5eed0242393530fdaaf715f4c0d46966bde194610478 | Selected text and full digest |
| W5_complete_local_orbit_members_v1.jsonl | 58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde | Literal U member line and full digest |

The mathematical dependency is the existing complete source/output evidence with all needed reductions reproved in the candidate. The W4/W5 deliverables' unrelated mathematical commentary is not used. In particular, no W3 range table or supplementary W5 U calculation is adopted. The source's eight named older seeds use no imported module or runtime source; their literal tuples are visible in the allowed W5 orbit source. U is identified by an actual full member line.

## Operations, output boundary and status

Operations during assembly were allowlisted text reads/searches, file byte hashing and creation/editing of the four personal package artifacts. No mathematical program, source, runner, executable, inline mathematical code, postprocess or search was executed. No children, external source, other live route, root state, inherited W3 artifact, audit, unrelated candidate or source archive was accessed. The initial parent assignment and operational status messages contain no additional mathematical premise.

Personal authored outputs are `CANDIDATE_PROOF_v1.md`, `CLAIM_CONTRACT_v1.md`, `PREAUDIT_BRIEF_v1.md` and this `INPUT_MANIFEST_v1.md`, all in `CANDIDATES/LOCAL_HIGH_CATALOGUE_v1`. They may be read for final packaging checks; they are outputs, not additional external mathematical inputs. All actual external input file hashes are recorded above. Final artifact hashes are supplied in the freeze notice rather than self-referentially inside this manifest.

The candidate package reuses existing exact evidence without rerunning it. In particular, the W4 successful certificate has no plan/binary digest fields; the W5 binary was not freshly inspected. The package accurately states those provenance boundaries. Existing evidence is digest-linked at its actual original paths and is not modified or silently copied to different filenames. All new mathematical claims have status candidate; no self-verification confers promotion, verifier-backed status or independent audit. Cross-family review has not run, and S-0001 remains unresolved.
