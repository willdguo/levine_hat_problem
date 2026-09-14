# Independent closed-form coverage argument — v1

Status: candidate argument, derived without assuming any search outcome.

Fix r distinguished seed classes. An extension with k genuinely new classes has sixteen outside tokens, paired at eight specified frequencies. Temporarily name the new classes distinctly, require every new name to occur, and allow each seed name to occur zero or more times outside. With q available names, separation at each pair gives exactly `q(q-1)` ordered choices. The eight frequencies are otherwise unrestricted, so there are `[q(q-1)]^8` assignments.

Inclusion-exclusion over the k required new names gives

`D(r,k) = (1/k!) sum_(j=0)^k (-1)^j binom(k,j) [(r+k-j)(r+k-j-1)]^8`.

Division by k! is exact because every new name is required to occur, so renaming the k new classes acts freely, with exactly k! labelled descriptions of each extension. The r seed classes are already distinguished by their nonempty seed intersections and must not be divided out. Thus D(r,k) counts precisely every allowed extension ending at `C=r+k`, for `0<=k<=16`.

This formula was derived independently of the recursive search and its recurrence. Equality of every reported total and discharged count to D(r,k), together with zero unresolved and failed counts, is a separate finite accounting check. It does not by itself establish the pruning inequality, symmetry correspondence, or absence of duplicate traversal paths; those have their own proofs in the reconstruction derivation.

The boundary cases agree directly with the domain: D(r,0) is `[r(r-1)]^8`, and D(r,16)=1 since all sixteen outside tokens must then have distinct new classes. Every intermediate k is permitted; original classes can remain absent outside, and new classes need only be nonempty.

## Arithmetic bounds for the search implementation

Each canonical outside-token assignment can be encoded using sixteen labels from at most 23 total names. Hence every actual or subtree completion count is at most `23^16<32^16=2^80`; doubling a symmetry representative's subtree count still counts distinct full objects and stays below the same full-domain bound. The unsigned 128-bit coverage totals and recurrence arithmetic therefore cannot overflow.

For any partial partition, `N<=15`, `C<=23`, and every row score lies between zero and N. The Gray-order representative count is at most `2^22`, and `Rsum<=15*2^22<2^26`. Both sides of the implemented pruning comparison fit well inside signed 64-bit arithmetic: `8*Rsum<2^29`, and `(4N-9)*2^(C-1)<=51*2^22<2^28` wherever the pruning test is used. Individual score updates are ordinary signed integers in a range far smaller than their capacity. The implementation's work counters are reporting fields, not inputs to the pruning or coverage arithmetic.

No actual evaluation of D or extra mathematical program has been run to create this document. A subsequent computational comparison, if undertaken, requires its own named source, runner, plan, input hashes, advance registration, bounds, and immutable outputs.
