# Exact reconstruction evidence manifest v1

Status: candidate. Administrative SHA-256 inventory; no mathematical execution was performed to create this inventory. All paths are relative to the shared workspace. This manifest does not hash itself. Earlier drafts and unexecuted versions remain preserved.

## Exclusive input identities

| Path | SHA-256 | Bytes |
|---|---|---:|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` | 6546 |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md` | `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a` | 5347 |
| `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/PREAUDIT_BRIEF_v2.md` | `747cc720d3c01e429e271fa821c70459d055eb21eb49d3fdccc720cc8a0711b6` | 310 |

## Reconstruction and complete evidence inventory

Only enumeration runner v2 and verification runner v3 were executed. Both were explicitly registered by root before their one invocation; both compiled with the explicit system SDK, used DEVNULL stdin, and enforced compiler120s/executable7200s timeouts. No earlier runner was executed. The source versions used were enumerate_v1.cpp and verify_v2.cpp.

| Path | SHA-256 | Bytes |
|---|---|---:|
| `AUDITS/LOCAL_HIGH_CATALOGUE_v2/RECON_INPUT_MANIFEST_v1.md` | `15bedf524cae53f450486996b20f46040ade8b563f96eb61065c05d6fc2fefe9` | 1583 |
| `AUDITS/LOCAL_HIGH_CATALOGUE_v2/RECON_WORK_v1.md` | `e2153426d5342048a65b84fa7c6825f0b69054a62acd0108289bd22df118e5e8` | 3736 |
| `AUDITS/LOCAL_HIGH_CATALOGUE_v2/RECON_WORK_v2.md` | `5ca6e1d27986ad2e30e4266b449f8a1d00345033f668b5b344f2047f62c69306` | 1638 |
| `AUDITS/LOCAL_HIGH_CATALOGUE_v2/RECON_WORK_v3.md` | `919b037de496d15de5c6a96cd763bd29c34fa19f658a461b6bebf26fd4fd5ef9` | 1419 |
| `AUDITS/LOCAL_HIGH_CATALOGUE_v2/RECONSTRUCTION_v1.md` | `dd6b4f082115520ae8470dddbc7c5307d4e7c0f2e5bdcff8581312ab69c83969` | 19229 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/RUN_PLAN_v1.md` | `d67f7d41af82820d0fbf16239b070d95d7d1310e9f3b1dde2c122e129518cdd8` | 2338 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/RUN_PLAN_v2.md` | `420df1e54cc51ac71d1d17c195974620a456648b2655be408431465623605a95` | 2018 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/VERIFY_PLAN_v1.md` | `b9c05f138ea7b0d9ae1b5edf39fbd70ec85035bd7f325c99d6d7be16b5c41d26` | 2951 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/VERIFY_PLAN_v2.md` | `fae8502c220dfda68059a68e6dd28f476193c68f9330a2ab5ed182907d78e904` | 2351 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/VERIFY_PLAN_v3.md` | `f5492f8145b83a2cde1a8bea7b86d2eee7695fe21bdf7951af5f5fef337536fa` | 2540 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/catalogue_v3.csv` | `5ca0b053ad73d9c3df0aaba8c21183cc4276bfd0683e533157c357b72e4f98fb` | 1214127 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/compile_v2.stderr.log` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | 0 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/compile_v2.stdout.log` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | 0 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumerate_v1.cpp` | `c63ec961e745c37122ef457898e8e64e509ef93a5e83c6593506b0a4253dd4d9` | 4569 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumerate_v2.bin` | `d071f9fc2802f9d842b79a7284397b844af86f34cbd33600020a434399bd0f44` | 75888 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumeration_run_v2.json` | `8fa7adba0e820c0f22b9832b5f6c76ad1b013d9273136f73fcaddd6f6eed6d01` | 277 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumeration_run_v2.sha256` | `f9343433715e77e758c3518a373bc5dad3774aab032ad2b2932603803c7fa328` | 965 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumeration_summary_v2.txt` | `0628a8909e2325714f3c41d8da1e9f45f9558717cab6d66f90505688ab7b844b` | 546 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumeration_v2.stderr.log` | `c80c3702e28e5f2ec6ea117e30e868c17dd0f65c1d497663abf41bb21234c422` | 88 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/enumeration_v2.stdout.log` | `931f4d917fc8e6f9621f18a5b03b80fbadbe0dfa83fc65f689c17820b7bcb67b` | 39 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/orbit_certificate_v3.csv` | `9ad0cde488d3606b1ae01c9de8f4c84348739a59458c73afc0088c263ffb5c7f` | 1611996 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/representatives_v2.csv` | `817b01b6a07d9be3b2e9e4b9f7968ea4e115de9391db9882551c736ef3792008` | 1476467 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/run_enumerate_v1.py` | `f98bcba38a69fa5ed85f1294f9522166db4521be7527e9139901b124fb60c498` | 2469 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/run_enumerate_v2.py` | `1248073074348040eb1860b72c27eb8d93ba08f9e57cdae5fc4778178680c7db` | 2510 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/run_verify_v1.py` | `98a9a9cfe15b2cc34e8846e0ad93a5fcd5022010f230b5683a33981ed300bcb0` | 2718 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/run_verify_v2.py` | `470bf762bce0cfb3d3f78fe8f9fc049467854ffb801c7ac6cd06ba362faf4ccc` | 2759 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/run_verify_v3.py` | `6d030a6def9b47aada69dd4e5e5b7c519fcfc3dd3ca4d01a8b51b836b11dc654` | 2759 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verification_run_v3.json` | `1bee779c2d7d3f3528d200f9f6e669573a702fec8cb4c4916f2c5d4deabedd8e` | 279 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verification_run_v3.sha256` | `a31cb1ddfdf63a0ffd44e1da4518d3607c0cc450bf6a032109578416aa5d9170` | 1151 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verification_summary_v3.txt` | `ea5520ade6bb6ef5029fb886d218f9f58306166bc7313bcde746c2f3b6c6fbc3` | 1342 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verification_v3.stderr.log` | `190d5bdc19b3f084d8f95747c04f1beac569b355f7debdd6c87cb91d1ed47d91` | 74 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verification_v3.stdout.log` | `003b367579205f15c97fbb5c9d93afaa1748ac60fb0c36c2bfbd08aabd0618af` | 59 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verify_compile_v3.stderr.log` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | 0 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verify_compile_v3.stdout.log` | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` | 0 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verify_v1.cpp` | `2dac9bec2bad1e5cd222449d30086225dacc35397f8f48669b740531ff3283b9` | 12143 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verify_v2.cpp` | `a80b731ab2b967e220e2c56ae7d010a7cb1e03bc27a2d56ad2388c4e10937160` | 12320 |
| `EVIDENCE/LOCAL_HIGH_RECON_v2/verify_v3.bin` | `079d8a0df1cccf144bd51e2fb564bc3b372e806e1c6859b688c235dab5b87e3c` | 82688 |

The completed verifier independently covered all 65,766,991 separated partitions via 27,329 disjoint full orbits and retained all 21,392 above-five members with their exact scores and orbit identifiers. The complete mathematical argument is RECONSTRUCTION_v1.md; the input boundary is RECON_INPUT_MANIFEST_v1.md. No promotion or cross-family audit status is conferred here.
