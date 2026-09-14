# Leakage audit — R-ZEROSHARP-COMP fixed-plane classification v4 brief v1

Verdict: **PASS**

This verdict is exact and version-bound to the following authenticated inputs, hashed before reading:

- `STATEMENT.md`: SHA-256 `003661cd7388c94f24d147cd5a99529a3ba0f87212bb331dec77c74d7678b5b7`
- `R-ZEROSHARP-COMP-fixed-plane-classification_v4_contract.md`: SHA-256 `a158e0c2f67ef18cbffdff7b60b2601af815472b9df6328b456b2156aa352c1b`
- `R-ZEROSHARP-COMP-fixed-plane-classification_v4_candidate.md`: SHA-256 `f1bad7dcd831f1840c5cde932387d8211714752063f4aa6bf67dba7e97b6b616`
- `R-ZEROSHARP-COMP-fixed-plane-classification_v4_reconstruction_brief_v1.md`: SHA-256 `038d8e39f11b4a5ab2a3b86ad0d2a604848258ba3e1b97444a2047ac1abd7b68`

The three supplied expected hashes for the contract, candidate, and brief matched exactly. No expected hash was supplied for `STATEMENT.md`; the digest above is the pre-read observed identity used to bind this audit.

## Rule applied

The brief may contain the claim contract and at most three one-sentence strategy hints. A hint may name definitions or promoted results, but may not state any unpromoted intermediate claim, ordered derivation step, case split, calculation or equation, witness value, or quotation or paraphrase of the candidate proof.

## Precise comparison evidence

After its title, the brief contains only:

1. An instruction to reconstruct exactly the named v4 claim contract, together with the contract's absence of promoted mathematical dependency. This is contract material: the contract itself states that there is no promoted mathematical dependency.
2. One sentence marked `Hint:`: `the contract's paired restricted-growth, exact class-subspace loss, and effective affine-action definitions may be useful.` This names three notions defined by the contract and merely says they may be useful.

The hint count is one, within the maximum of three. The hint does not assert a proof lemma or other unpromoted intermediate claim; prescribe an ordered derivation; introduce a case split; give a calculation, equation, numerical witness, or witness value; or quote or paraphrase any candidate-proof reasoning. In particular, it omits the candidate's recurrence and domain derivation, mask-loss and Walsh equations, primal/dual enumeration method, group-count derivations and invariance argument, template generation and orbit calculations, exhaustive-census construction, frontier-production procedure, and implementation/reproducibility details.

Therefore the authenticated reconstruction brief satisfies the stated leakage rule relative to the authenticated contract and candidate.
