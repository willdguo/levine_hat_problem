# Leakage input manifest — `INC_SIMPLE_SMALL_STARS_v1`, version 1

Role: isolated leakage checker. Result record: `LEAKAGE_v1.md` in this directory.

The following are all mathematical work-product inputs actually opened by this checking turn:

| Input | Version or identity | SHA256 |
|---|---|---|
| `STATEMENT.md` | Fixed statement `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CANDIDATE_PROOF_v1.md` | Candidate version 1, contract `INC-SIMPLE-SMALL-STARS-001` | `7be9b2eac16792999c682cd65e77a18b68a44e01fa4f0cb7696887f3e487b0da` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/CLAIM_CONTRACT_v1.md` | Contract version 1 | `a1220f614d7e11146e983256f13ce53e42d00f388a3e3501e3c9ffb0a6ce4f04` |
| `CANDIDATES/INC_SIMPLE_SMALL_STARS_v1/PREAUDIT_BRIEF_v1.md` | Brief version 1 | `99987e2775c7caf7b690f9766feb51fc1984b27fafecd6fb91f4f319ebfd1f1d` |

Promoted dependencies: none.

Non-file context consisted of the checker assignment and the governing environment and protocol instructions. The assignment supplied the three candidate-bundle paths and expected hashes, the four-file allowlist, the leakage criterion, and the output paths. No other mathematical work product was supplied or opened in this checking turn.

File handling: the current directory was confirmed; an unavailable `python` invocation read no files; `python3` then read and SHA256-hashed the four allowed inputs. No referenced files, manifests, audits, routes, prior proofs, agent inventory, public sources, or mathematical-computation outputs were consulted. This checker used file writing and hashing only to produce its immutable records. The checker inspected its own output text to verify literal LaTeX and exact input identifiers; those outputs introduce no additional mathematical source.
