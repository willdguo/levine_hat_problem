# Structured gadget finite-scan preregistration request v1

Status: **proposed, not registered, not executed**. This is a materially different finite structured family, not a changed-seed repetition of the completed random search. No new source compilation, syntax execution, or mathematical run has occurred.

## Exact finite family

Fix q=(0,1), a=(1,0,0) in F_2^3 x F_2. Start from the doubled split-star core rho9: P contains the two a,b=0 tokens; R contains the twelve other b=0 tokens; seven B_v classes contain the respective doubled b=1 tokens. These are nine inherited classes, named P=0,R=1,B_v=v+1.

Attach (q,0) and (q,1) to every ordered pair of distinct inherited classes. There are 9*8=72 choices. Then detach each of the thirty actual tokens in turn into a new singleton class. Every pre-detachment class has at least two tokens, so this yields exactly ten nonempty classes. Distinct q attachments and subsequent splitting preserve all separation. This gives exactly 2160 construction cases before canonical deduplication.

Enumerate every case and deduplicate only by first-appearance class names. No quotient by unproved mathematical symmetries is used. Evaluate every resulting distinct partition, all fifteen local scores, and every permitted class merge by exact integer sums. The output retains every distinct partition with all of its construction origins and all exact local/merge scores. A completed scan can therefore address this explicitly finite gadget family only. It cannot settle the universal high-class bound or universal compression theorem.

## Named sources and reuse

New main source: `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.cpp`, SHA-256 `73051378b0b675f68a65403e119d51e59b06986b42999f652460f30efcbf5c7d`.

Reused exact evaluation source: `EVIDENCE/MANY_CLASSES/compression_search_v1.cpp`, unchanged SHA-256 `0a122e158bd1fc6b0940b423baaf4ea727d9defd6808f0e0f311c007164ad9ea`. The new source includes this file with its old main renamed to an unused function. Neither that old main nor its random initialization/mutation/search functions is called. Only the exact canonicalization, row-vector construction, integer score, all-merge evaluation, restriction testing, and prior derived checks are reused.

Before the scan, same-author consistency checks verify pi10/pi11 and the new analytic G from `ADVERSARIAL_DELIVERABLE_v3.md`: G score 10603/1024; its 36 merge drops have multiplicities 19:6, 41:2, 1:1, -7:12, -11:3, 37:12 at denominator 1024; and all fifteen G restrictions are nonsharp. A mismatch aborts before the finite scan. Passing is not independent verification.

## Named execution and receipt

Runner: `EVIDENCE/MANY_CLASSES/run_structured_gadget_scan_v1.py`.

After root registration, invoke `/usr/bin/python3` with that named runner. It compiles the named new source with `/usr/bin/clang++ -O2 -std=c++17` and invokes the compiled program exactly once. Both mathematical source hashes are checked before compilation. No network, external solver, other source/route inputs, or inline stdin program is used.

Preserved outputs:

* `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.bin`.
* `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.log`.
* `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.result.json`.
* `EVIDENCE/MANY_CLASSES/structured_gadget_scan_v1.receipt.json`.

The receipt records source, reused source, runner, and plan hashes; UTC start/end; individual and total elapsed times; compile and executable exit codes; timeout flags; result hash on success; and the closed log digest. Runtime exceptions are recorded and re-raised.

## Runtime and outputs

Expected compilation 1-5 seconds; timeout 60 seconds. Expected scan 1-15 seconds based on the earlier kernel run, with at most 2160 construction cases; internal scan limit 120 seconds checked between complete distinct-partition evaluations. Executable timeout 180 seconds; overall runner bound approximately 240 seconds. If the internal limit is reached, the output explicitly says incomplete and records the processed count, so no full-family conclusion is available.

The scan does not stop at the first witness: it processes the finite family to completion within the stated limit. It reports generated cases, distinct count, processed count, completeness, none-sharp count, all-strict-loss witness count, and a best admissible record index. Every record includes the exact thirty-token partition, every construction origin, original score, all fifteen local scores, and all permitted-merge scores. Mathematical arithmetic is integer-only; floating point measures time only.

Any all-strict-loss witness would refute only the proposed weak compression mechanism, unless its score also exceeded 171/16. Every such claim still requires a frozen claim contract and full audit cadence. Same-author results earn at most **self-audited** status, no verifier-backed or independent credit. A negative completed scan rules out only this exact finite gadget family as a source of such a witness; incomplete or failed execution is inconclusive even for that family.
