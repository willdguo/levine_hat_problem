# Proof-aware repair report — `ALL-LOW-CONNECTED-001 v3`

Status: **candidate**.

## Inputs and diagnosis

The v2 hostile audit returned `PASS`, while every proof-blind reconstruction stalled after recovering the incidence identity

\[
\sum_H(5-A(H))+\mathbb E\Delta=75-7A_4.
\]

The blind attempts did not identify a counterexample or a false step.  They failed because the accepted reconstruction brief, correctly constrained to three non-leaking one-sentence hints, reveals none of the bespoke content that does the real work: the bad-cut support criterion, paired complement loss, parallel-edge event lemma, punctured additivity, the low-rank hyperplane counts, bridge corrections, and the cycle-space sum-free bound.  Re-deriving that entire chain from the contract is substantially stronger than checking the explicit candidate.  The finite local computations made by one reconstruction were orthogonal to the analytic v2 proof and therefore left the middle class counts unresolved.

Thus the reconstruction failure is epistemic/navigation failure, not an exact mathematical obstruction to the theorem or to v2.  In particular, the proposed intermediate assertion \(\mathbb E\Delta\ge3/16\) is only sufficient and is not required in the rounded cases; treating it as the sole target obscures the candidate's arithmetic mechanism.

## Repair produced

A new immutable candidate package is stored at `CANDIDATES/ALL_LOW_CONNECTED_v3/`.  Its proof preserves every derivation of v2 and adds an explicit reader map before the proof: it states the sole probability interface, distinguishes direct from integrality-rounded cases, defines recurring parameters, and gives a disjoint exhaustive table by \(m\) and \(C\).  This prevents a proof-aware reader from mistaking the incidence reduction for the terminal missing lemma and makes the global coverage check mechanical.

Exact files:

- `CANDIDATES/ALL_LOW_CONNECTED_v3/CANDIDATE_PROOF.md`;
- `CANDIDATES/ALL_LOW_CONNECTED_v3/CLAIM_CONTRACT.md`;
- `CANDIDATES/ALL_LOW_CONNECTED_v3/RECONSTRUCTION_BRIEF.md`;
- `CANDIDATES/ALL_LOW_CONNECTED_v3/VERSION_CHANGE_RECORD.md`;
- `CANDIDATES/ALL_LOW_CONNECTED_v3/INPUT_MANIFEST.md`.

The result remains **candidate**.  Prior v2 audits do not transfer.  The decisive next test is the complete v3 verification cadence, with a fresh reconstruction role receiving only the accepted v3 brief and contract.  Because the brief may not leak intermediate lemmas, reconstruction may still fail even if the proof is correct; such a failure is a protocol failure to reproduce, not a mathematical refutation, and cannot promote the claim.
