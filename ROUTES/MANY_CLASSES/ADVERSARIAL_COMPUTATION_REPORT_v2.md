# MANY_CLASSES structured-gadget execution report v2

Status: **self-audited**. Same-author finite-family calculation, no independent-wave credit. This is the final report for the bounded v3 adversarial assignment. No route closure, universal compression conclusion, or status advancement is claimed.

## Exact outcome and remaining gap

The registered finite scan completed all 2160 construction cases, representing 1586 distinct labelled partitions after canonical class-name deduplication. All 1586 were processed and all were none-sharp. None has every permitted merge strictly decrease A4.

More precisely, define

    Delta(pi) = max over permissible merges [A4(merged pi)-A4(pi)].

For this exact finite family, the completed same-author calculation gives

    min_pi Delta(pi) = 11/1024.

The minimum is attained by the explicit analytic gadget G in `ADVERSARIAL_DELIVERABLE_v3.md`, saved as record 26. Thus every partition in this finite family admits a strictly improving merge of at least 11/1024. This is a calculation about the stipulated family, not the universal class of C>=10 partitions.

The proposed universal weak compression statement requires Delta(pi)>=0 for every all-separated none-sharp C>=10 partition. A counterexample would require Delta(pi)<0 for one complete such partition, with every permitted merge checked. No such object was produced. The central C>=10 bound and S-0001 remain unresolved.

## Frozen family and complete scope

The family fixes q=(0,1) and a=(1,0,0), and starts from the nine inherited classes of the doubled split-star core rho9. These are P, R, and seven B_v, with respective original token counts 2,12,2,2,2,2,2,2,2 before attaching q endpoints.

For each of the 9*8=72 ordered pairs of distinct inherited classes, place (q,0) and (q,1) in those classes. For each of the thirty labelled tokens, detach that token into a new singleton class. This produces exactly ten nonempty classes and preserves all separation. All 2160 choices were generated. The only deduplication canonicalizes names by first appearance in the fixed token scan; no mathematical orbit quotient was used.

The source retained every construction origin for every distinct partition and wrote each complete thirty-token partition, all fifteen local scores, and every permissible-merge score. It did not stop after finding or failing to find a promising object. The result explicitly records `complete: true`, `unique_partitions: 1586`, `processed_partitions: 1586`, `none_sharp_partitions: 1586`, and `strict_loss_witnesses: 0`.

## Reconciliation of 2160 origins with 1586 distinct partitions

The deduplication count also has a direct combinatorial explanation.

* In the 56 ordered attachment pairs that avoid R, six of the eight original size-two classes remain untouched by q. Splitting either of the two tokens of any such class gives the same two singleton classes. This yields 56*6=336 duplicate origins.
* In the 16 ordered attachment pairs that use R, seven original size-two classes remain untouched. The same duplication gives 16*7=112 more duplicate origins.
* Detaching (q,0) erases its previous attachment choice. For each of the nine retained (q,1) attachments, the eight possible distinct former (q,0) attachments produce one partition, giving 9*(8-1)=63 duplicate origins. Detaching (q,1) gives another 63.

No other collisions occur. If a q endpoint is detached, it is the unique newly detached q singleton, so the retained q attachment is recoverable. If neither q endpoint is detached, both attachments are recovered from the remaining token in their original inherited classes (or the still-large R class). Within a fixed attachment, a detached token is recoverable except for the two symmetric choices from an untouched size-two class.

Therefore

    2160 - (336+112) - (63+63) = 1586.

Equivalently, the construction has 1120 single-origin partitions, 448 two-origin partitions, and 18 eight-origin q-detachment partitions. Their partition counts sum to 1586, and their origin multiplicities sum to 1120+2*448+8*18=2160. This reconciliation uses the registered source's construction and the preserved origin lists; it does not involve an extra mathematical program. Record 26 visibly has the expected two origins, detaching token 1 or token 17 from B_a under q0->P,q1->R.

## Exact representative retained by the scan

Record 26 is the analytic G with token classes

    [0,1,2,3,2,4,2,5,2,6,2,7,2,8,0,2,0,9,2,3,2,4,2,5,2,6,2,7,2,8].

Its score is 10603/1024. Its 36 original-minus-merged score numerators, at denominator 1024, have the complete multiplicities

    19:6, 41:2, 1:1, -7:12, -11:3, 37:12.

Its maximum permissible improvement is therefore 11/1024, exactly matching this same worker's prior hand derivation in the v3 artifact. The execution's initial checks confirmed this exact score, all 36 merge differences, and all fifteen nonsharp restrictions before scanning the family. The prior pi10/pi11 same-author checks also passed. None of these comparisons confers independent verification.

## Pre-execution registration and single invocation

Root stated in a procedural authorization message that it had read the full new source, runner, plan, and reused kernel, and had registered this exact finite scan in REGISTRY before execution. This worker did not read REGISTRY or another prohibited route. Root authorized exactly one invocation and required confirmation that the four output paths were absent.

An administrative existence check confirmed the binary, log, result, and receipt paths all absent. The worker then invoked `/usr/bin/python3 EVIDENCE/MANY_CLASSES/run_structured_gadget_scan_v1.py` exactly once. No generic random search was called, and there was no rerun, changed source, additional mathematical program, or mathematical postprocessing. Later tools only read or hash the named artifacts and wrote this report.

The receipt records these actual input hashes:

| Input under EVIDENCE/MANY_CLASSES | SHA-256 |
| --- | --- |
| `structured_gadget_scan_v1.cpp` | `73051378b0b675f68a65403e119d51e59b06986b42999f652460f30efcbf5c7d` |
| `compression_search_v1.cpp` | `0a122e158bd1fc6b0940b423baaf4ea727d9defd6808f0e0f311c007164ad9ea` |
| `run_structured_gadget_scan_v1.py` | `a08217f0617e2a97ec5e9dc9a100c30b11b9661ade41aca6b0779d60fccf94f8` |
| `STRUCTURED_GADGET_PREREG_REQUEST_v1.md` | `aeb1ffbc9b8885cda80e6c5d276d5be9bb9d30a086afdd71faf26ca760889370` |

## Actual execution receipt and preserved artifacts

The unchanged actual receipt is `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.receipt.json`, SHA-256 `61121d4c9710718fae16aa813bc12da3d305589fa18b02d10f380a76f419fe17`.

It reports start 2026-09-11T23:44:15.325330+00:00 and finish 2026-09-11T23:44:16.851331+00:00. Compilation and execution both exited zero with no timeout. Compile elapsed approximately 1.063 seconds, executable elapsed approximately 0.458 seconds, and total elapsed approximately 1.526 seconds. The source's narrower scan interval was approximately 0.099 seconds. Fixed limits remained 60 seconds compile, 180 seconds executable, and 120 seconds internal scan. Runtime does not supply mathematical evidence.

Other preserved outputs are:

* Full exact result: `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.result.json`, SHA-256 `e14e4c13b11dada09db99a4b407ebd6097cbf1316f59fa019a9c8a7e36ee2b19`.
* Full log: `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.log`, SHA-256 `1d9b91fcc46fdd9924501a676780a018e3fa64442dc903d53b8b4678e28054ae`.
* Compiled binary: `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.bin`.

## Two preserved failed gadgets and materially new retry conditions

1. **Pi10, unmodified doubling:** C=10, A4=5341/512. Its 37 permitted merges comprise 21 strict losses of 19/512 and 16 neutral changes. Thus Delta(pi10)=0. It refutes a universally strict-improvement assertion but fails as a weak-compression counterexample. Its full hand proof is frozen in `ADVERSARIAL_DELIVERABLE_v2.md`; the general neutral-Q lemma explains the obstruction for every unmodified D(rho).
2. **G, attached endpoints with compensating leaf split:** C=10, A4=10603/1024. Its formerly helpful P--R merger is forbidden and all neutral mergers disappear, but 15 new merges improve the score. Thus Delta(G)=11/1024. Its complete hypotheses and six merge-orbit calculations are frozen in `ADVERSARIAL_DELIVERABLE_v3.md`. The present finite scan extends its failed mechanism to every registered attachment/one-token-split variant.

A materially new retry would need to leave this exact family: for example, a different inherited core, a change involving additional token incidences beyond the single compensating detachment, or a new analytic compression argument that controls the observed improving leaf mergers. Merely changing class names, selecting another attachment already scanned, changing a seed, or repeating the completed generic random search is not materially new. No such retry or further execution is launched here.

The bounded adversarial assignment ends with these immutable exact method results and the explicit unresolved weak-compression gap. Root will reconcile the user-requested constructive/adversarial outputs after the constructive worker freezes. This worker has not read that worker's content and claims no route closure or universal theorem.
