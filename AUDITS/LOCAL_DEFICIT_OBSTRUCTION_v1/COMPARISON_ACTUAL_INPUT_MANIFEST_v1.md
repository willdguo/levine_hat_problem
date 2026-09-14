# Actual-input manifest — exact comparator v1

This record binds the external input bundle actually read for the comparison of candidate LOCAL_DEFICIT_OBSTRUCTION v1 against corrected reconstruction argument v2. No references were followed beyond the exact allowlist. Source/plan authoring and administrative reads/hashes preceded any requested comparator execution.

| External input path | Actual SHA256 |
|---|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CLAIM_CONTRACT_v1.md` | `4362161e81bedcfad6da1d79db8d514be982bdca7adcec4eaf3440afc4dbf30f` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/CANDIDATE_PROOF_v1.md` | `a087181773faf62559d34dd5baa4e745b4098ce74a82ca38a89fc3b3eea5f4fa` |
| `CANDIDATES/LOCAL_DEFICIT_OBSTRUCTION_v1/PREAUDIT_BRIEF_v1.md` | `c912ba2448b7a1099b54d50e68d9977d0427c3382ddb3e3358b74054bec75deb` |
| `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_v2.md` | `614fbe5d285140eff78c4a5f8b2c15d02de4692d3c9f49aeb77719fdc3700c3f` |
| `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/COMPARISON_INPUT_MANIFEST_v1.md` | `cf6593faf5e3374b434760b67e8c3727c18fb1bf605e9968d173ea474a4ed0dc` |
| `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_INPUT_MANIFEST_v1.md` | `6fcf95c701c92001c76db5ace1ec9e19cffef6d2b6211541b6e0fb0593281263` |
| `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_CHANGE_AND_FREEZE_v1.md` | `e803a90c7dfa48abbb3baff87d236bc7577713c894089399b4a6848333263101` |
| `AUDITS/LOCAL_DEFICIT_OBSTRUCTION_v1/RECONSTRUCTION_ARTIFACTS_SHA256_v1.txt` | `d873f187313f9fe012de35738c53f97b07d1ce88021a391b7432bd3655d5f515` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruct_direct_v2.py` | `e1da83957893a04981285561c226fc99861259dee65441351f4617250e6b1116` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/run_reconstruct_v2.py` | `aaa53770fe091530052e83c15f2c1630aa4380845ec1b857732da4c21e424f15` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/RUN_PLAN_v2.md` | `50209525c715912c709ac2b7730b876a34b8115108e8a73f8d38be1f2f0a49df` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_rows_v2.json` | `a81908e284a42d9787fc47a64d62aa0ee9e6d64bcd772424aea2000ccd247197` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_maxima_table_v2.md` | `2a84bfc2fa4671ac576a252759d19b7f035be53138756a60172610e06114d9c7` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_run_v2.log` | `70f44fffddb2437aaf0506e43fb1ffa7d0d53796741a484baf04904ff316b645` |
| `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_RECON_v1/reconstruction_execution_v2.json` | `4d0996d81fe84871ec51fdd0e301a1a555295325c0ad39c41c76dd02d0b65bde` |

The 371,857-byte full-row JSON was first inspected by a beginning-of-file read; all its bytes were hashed. The separately preregistered comparator, if authorized, reads and checks the complete JSON structure rather than relying on this excerpt. The completed immutable comparison and execution receipt identify whether and how that full check ran.

The first input read was `COMPARISON_INPUT_MANIFEST_v1.md`. All specified claim, proof, brief, reconstruction, provenance, source, runner, plan, table, log and receipt texts were read. The allowed artifact-hash manifest names earlier files outside this allowlist; those files were neither read nor hashed here. In particular the uncorrected reconstruction argument v1, unexecuted reconstruction source/runner/plan v1, and candidate's copied evidence were not opened. Hash strings quoted in permitted texts do not imply reading their named files.

Promoted dependencies: none. No hostile or leakage verdict, earlier comparison, root record, route/search record, other candidate file, web source, or child-agent output was accessed. No children or web calls were used. The comparator task message and inherited administrative tool/workspace instructions were received, and messages proposing the named comparator check and requesting root preregistration were exchanged. Any further root reply concerning this check is administrative execution authorization, not an additional mathematical input; the completed comparison records it.

Internally authored comparator materials are `EVIDENCE/LOCAL_DEFICIT_OBSTRUCTION_COMPARE_v1/compare_exact_v1.py`, `run_compare_v1.py`, `RUN_PLAN_v1.md`, this manifest, and the eventual exact comparison, saved run evidence and freeze hashes. These generated materials are not externally supplied mathematical inputs. Every mathematical execution, if any, must be specifically authorized after review and preregistration and identified in the completed comparison. No executable mathematical check was run while preparing this manifest.

This actual-input record is immutable. Any correction requires a new version.
