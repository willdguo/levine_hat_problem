# Leakage input manifest — `INC-SMALL-PAIRCUTS-001`, version 1

Role: fresh isolated leakage checker. Associated verdict: `LEAKAGE_v1.md`. No mathematical status advance.

## Actual file inputs

Complete contents of these four pre-existing files were read in the listed order:

| Input | Revision | Observed SHA256 |
|---|---|---|
| `STATEMENT.md` | `S-0001` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CANDIDATE_PROOF_v1.md` | `v1` | `2874f47a8c3d2ba99d78cda5dd79e201f0bb7bc2d8f0c467530fd8db3a396172` |
| `CANDIDATES/INC_SMALL_PAIRCUTS_v1/CLAIM_CONTRACT_v1.md` | `v1` | `5ca0c3005b69b0e4a93178bb3a43586d924ff1f54641ef6f2f6ee26bf3434f26` |
| `CANDIDATES/INC_SMALL_PAIRCUTS_v1/PREAUDIT_BRIEF_v1.md` | `v1` | `571d763da132a8da2a15d1c92c0c4f62829cf305af18ce42b5c800e28d89a746` |

All observed hashes match the pinned assignment hashes. Promoted-dependency inputs: none.

## Actual instruction and tool exposure

- The session's system/developer instructions, tool documentation, environment context, recommended-plugin list, and user-provided campaign instructions were present. These included the target and verification protocol, but no separate proof, route discussion, author defense, or earlier cadence verdict. No raw serialized prompt file was supplied, so no byte hash is claimed for instruction context.
- The parent assignment supplied the role, the four pinned paths/hashes above, leakage criteria, isolation restrictions, exclusive output paths, and the requirement to use new versions for later corrections. It supplied no other proof content or audit verdict. This was a runtime message rather than a separately hashed file.
- The first file-reading invocation failed with `zsh:1: command not found: python` before opening any input. A subsequent invocation using `python3` exposed precisely the four authorized file contents and hashes.
- The checker wrote `LEAKAGE_v1.md`, then inspected it as its own output. A format assertion failed because command transport removed LaTeX backslashes. A diagnostic inspection exposed one substring of that same output, confirmed the absence of control characters, and reported its SHA256 as `00fde840c862c4812ab0dc6d692689546d760a9b1b6fc561d79f65ba955c1b98`. This first output remains immutable.
- An attempted correction tool call failed at JavaScript parsing with `SyntaxError: Unexpected identifier 'LEAKAGE_v1'`. That invocation performed no file access or modification.
- The checker subsequently read its own first output to create `LEAKAGE_v2.md` with restored inline LaTeX delimiters, updated manifest link, and an explicit revision note. It authored both manifests in exclusive-create mode and checked the serialized outputs. These are this check's own products, not other-agent evidence or verdict inputs.

## Isolation and serialization

No other pre-existing file, source-reference target, author manifest, search artifact, other-agent cadence verdict, inventory, other agent message, child context, web result, or mathematical-computation output was accessed. Hashing and text checks served only file integrity and serialization. No mathematical correctness verdict was requested or issued.

The corrected verdict was created using raw strings and checked for literal `\(` and `\)` delimiters around all three inline vertex-count references. Every new output was checked to round-trip unchanged and contain no control characters other than newlines. Later corrections require new versions.

The first verdict is superseded for serialization by the second version; use the second version as the accepted record.
