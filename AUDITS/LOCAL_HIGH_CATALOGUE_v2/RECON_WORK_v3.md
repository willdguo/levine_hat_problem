# Reconstruction work v3

Candidate. Continues v1 and v2 without modifying them.

Root explicitly registered and authorized one enumeration invocation after reading its source, runner, and plan. It supplied no mathematical feedback. The authorized command was `python3 EVIDENCE/LOCAL_HIGH_RECON_v2/run_enumerate_v2.py`; it ran once with outer stdin redirected to DEVNULL as well as the saved subprocess DEVNULL settings. Compilation and enumeration both returned zero within their saved 120-second and 7200-second timeouts.

The enumerator retained 27,329 complete orbit-minimum representatives, 14 having score above five. Every retained representative, including every low-score representative, is in `representatives_v2.csv`, SHA-256 `817b01b6a07d9be3b2e9e4b9f7968ea4e115de9391db9882551c736ef3792008`. These output counts alone do not certify complete domain coverage or the claim.

The independent verifier packet is source verify_v2.cpp, runner run_verify_v3.py, and VERIFY_PLAN_v3.md. It has not been compiled or run as of this writing; operational registration is pending. Its prospective input is exactly the completed representative CSV above. The required remaining boundaries are independent orbit/count coverage at every class count, independent representative scores, all seed scores/orbit memberships/sizes, pairwise disjointness, all catalogue-member direct scores, and literal sharp catalogue equality.
