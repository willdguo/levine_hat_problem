# Fixed statement for the weaker publication theorem

Revision: PW-S-0001

This file fixes the replacement objective. It does not alter or supersede the historical contents
of `../STATEMENT.md` inside the original exact-conjecture record.

## Objects and conventions

Use the problem objects, notation, quantifier ranges, and edge-case conventions fixed in
`../STATEMENT.md` and in `levine_hat_improved_upper.pdf`. In particular, \(\Pi\) is an arbitrary
partition of the thirty distinct labelled affine columns \((a,b)\), with
\(a\in\mathbb F_2^4\setminus\{0\}\) and \(b\in\mathbb F_2\). Columns in one class share one fair
bit, bits of distinct classes are independent, and the maximum defining \(A_4\) ranges over all
sixteen rows, including zero.

Define
\[
s_\Pi=\bigl|\{a:\Pi(a,0)\ne\Pi(a,1)\}\bigr|.
\]
The relation is *all-separated* exactly when \(s_\Pi=15\). For each three-dimensional linear
hyperplane \(H\le\mathbb F_2^4\), its restriction is the induced equivalence relation on the
fourteen labelled columns with nonzero frequency in \(H\). “Sharp” and “nonsharp” refer to the
literal separated fixed-plane classification used by `P-ZSC-FP-001`, `P-SELECTED-ONE-001`, and
`P-ZSC-UNION-001`.

## Theorem to prove

For every admissible partition \(\Pi\),
\[
\boxed{A_4(\Pi)\le \frac{2415}{224}=\frac{345}{32}.}
\]
Consequently, using the established reduction
\[
V_2\le\frac1{30}\max_\Pi A_4(\Pi),
\]
prove
\[
\boxed{V_2\le\frac{161}{448}=\frac{805}{2240}.}
\]

## Required three-case coverage

1. If \(s_\Pi\le14\), apply promoted `P-SLE14-001`.
2. If \(s_\Pi=15\) and at least one hyperplane restriction is sharp, apply promoted
   `P-SELECTED-ONE-001`.
3. If \(s_\Pi=15\) and all fifteen hyperplane restrictions are nonsharp, prove the sevenfold
   incidence inequality and combine it with the nonsharp local bound \(A_3\le161/32\):
   \[
   A_4(\Pi)\le \frac17\sum_H A_3(\Pi|_H)
   \le\frac17\cdot15\cdot\frac{161}{32}
   =\frac{2415}{224}.
   \]

The factor is \(1/7\), and the final comparison is equality at the stated upper bound. The strict
comparison needed in cases 1 and 2 is
\(171/16=2394/224<2415/224\).

## Edge cases and success criterion

The proof must cover every class count, loop and parallel-edge pattern, shared class-bit identity,
all-separated sharp/nonsharp pattern, and all fifteen hyperplanes. It may not assume independence
between different restrictions. Every expectation and inequality must have its direction checked.

Completion requires an immutable universal candidate to pass leakage checking, hostile audit,
proof-blind reconstruction, exact comparison, and any checklist supplement, then be promoted in
`../PROVED.md`. The user’s manual checks discharge only the optional different-model-family review
for `P-SLE14-001`, `P-SELECTED-ONE-001`, and the weak zero-sharp averaging claim; they do not waive
the version-bound internal cadence. A publication-ready self-contained package, LaTeX source, final
rendered PDF, code/certificate supplement, and exact manifest must be present under `PROOF_WEAK/`.
