# Input manifest for independent reconstruction, version 1

Bound reconstruction: `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_v1.md`, SHA256 `97801421ce0f4a3e971c63a8c62b0bbd21c6814ef502df72cb1537a5937563f1`.

Claim identity: `INC-SMALL-COMPRESSION-001`, version 1. Reconstruction status: **candidate**. Promoted dependencies: none. Frozen on 2026-09-14.

## All external mathematical inputs actually read

1. `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
2. `CANDIDATES/INC_SMALL_COMPRESSION_v1/CLAIM_CONTRACT_v1.md`, SHA256 `7890d3c3ac86a47785acdb188d93fe5c643dabf074f09104214e89c269687220`.
3. `CANDIDATES/INC_SMALL_COMPRESSION_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `2d966d730eb7630a4af2f6cbead1480338eecd763d50bc9b4aafb6d6bd52bb10`.

The three files were read together after verifying these hashes; their hashes were checked again before freezing. No other external mathematical input was read. No file referenced by those inputs was followed.

## Own artifacts and inspection

- Early self-generated working artifact: `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_WORKING_v1.md`, SHA256 `3a6e7cef11134467c9b9b41c7cd74dce072347ab1d633b3554ce25b79dff7818`. It was written during this reconstruction and was not received from another context.
- The reconstruction was initially written as `AUDITS/INC_SMALL_COMPRESSION_v1/RECONSTRUCTION_DRAFT_v1.md`, whose serialized contents were read in full to inspect the mathematics and literal LaTeX. Its SHA256 was `97801421ce0f4a3e971c63a8c62b0bbd21c6814ef502df72cb1537a5937563f1`. It was then renamed without a content edit to the bound final reconstruction path above.
- This manifest was drafted, inspected, and frozen without altering the reconstruction.

## Isolation and execution record

The root assignment supplied only the three authorized mathematical file identities and protocol instructions. No candidate proof, hostile audit, leakage report, comparison, checklist, route artifact, registry, failed-route record, promoted-result file, search transcript, other agent's content, or prior candidate version was read. There was no web access, agent inventory, child-agent delegation, or external theorem lookup.

The proof was developed analytically. No mathematical computation was run and no computational certificate is a dependency. Tool use was restricted to reading the three inputs, creating this agent's working and reconstruction files, inspecting its own serialized output, checking hashes, and file operations needed to freeze the deliverables. The directory `EVIDENCE/INC_SMALL_COMPRESSION_RECON_v1` was created but has no computation artifact because no experiment was needed.

Progress messages sent to the root contained only reconstruction status and, once a complete route was found, a short description of the mechanism. No mathematical information was received back from the root or any other agent.

This is a complete proof-blind argument for the exact contract, using the brief's neighbor-transfer, universal-vertex, component-rank, and singleton-cut mechanisms; the final case also charges two-vertex cuts globally. It makes no verdict on an unseen proof and claims no outside-family audit status.
