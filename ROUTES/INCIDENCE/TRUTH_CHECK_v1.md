# Truth check of `ALL_LOW_CONNECTED_v2`

Status: **self-audited diagnostic**. This is a proof-aware adversarial check of the immutable candidate `CANDIDATES/ALL_LOW_CONNECTED_v2/CANDIDATE_PROOF.md`; it does not advance that candidate's verification label.

## Inputs

I read `AGENTS.md`, `STATEMENT.md`, every file in `CANDIDATES/ALL_LOW_CONNECTED_v2/`, every file in `AUDITS/ALL_LOW_CONNECTED_v2/`, and the evidence explicitly discussed by the reconstruction records. I did not alter any candidate or audit artifact.

## Exact verdict

I did **not** find the alleged missing universal positive-loss argument in the middle class-count range. More precisely, the candidate does not try to obtain a positive deficit from the local-score hypothesis separately for each middle class count. It proves the universal paired-loss estimate

\[
7A_4(\pi)\leq 75-\frac{p}{2},
\]

where (p) is the probability that the original random cut support is contained in no affine eight-set (Q_z), and then proves sufficient lower bounds for (p) by an exhaustive graph-structural case split. The middle values (C=7,8,9,10) are explicitly covered in Sections 6--8, with dyadic rounding where (p<3/8). Values (C\geq 11) are covered uniformly in Section 9. Thus the failed proof-blind reconstructions correctly show that their authors did not independently rediscover this graph argument; they do **not** identify a mathematical omission in the written candidate.

Subject to the detailed checks below, the written argument is genuinely complete for its restricted claim contract. This diagnostic does not establish the full campaign target because the contract additionally assumes connectedness, (C\leq16), and all local scores at most (5).

## Reconstruction of the purportedly missing bridge

For every original class assignment (e), define

\[
\Delta(e)=\sum_H\max_x f_{H,e}(x)-7\max_x f_e(x).
\]

Each frequency occurs in seven hyperplanes, so evaluating all local terms at a global maximizing row gives (Delta(e)\geq0). Complementation gives the exact identity

\[
\Delta(e)+\Delta(1-e)=\sum_H R_{H,e}-7R_e.
\]

If the cut support (D_e) is bad, take global maximizing and minimizing rows with difference (z
eq0). On (H_z) their score difference is zero, but badness forces (D_e\cap H_z\neq\varnothing). Character orthogonality then makes the local score nonconstant, so its integral range is at least (1). Every other local range dominates the signed difference of those two rows, and summing those differences gives (7R_e). Hence

\[
\Delta(e)+\Delta(1-e)\geq1
\]

on every bad support. Complementation preserves (D_e), so (mathbb E\Delta\geq p/2). The actual local hypotheses give (sum_H A(H)\leq75), proving the displayed universal estimate. This uses the original shared bits throughout and requires no unproved independence assertion.

## Middle class-count coverage

The candidate's case partition is exhaustive after writing (m) for the number of distinct unordered graph edges.

1. If (m\leq13), Section 4 proves (p\geq3/8), independently of (C).
2. Otherwise (m\in\{14,15\}), so the graph is simple or has exactly one duplicated unordered edge.
3. For (C=7), the duplicated case has (p\geq5/16), and integrality of (128A_4) excludes the next numerator; the simple case has (p\geq3/8).
4. For (C=8), the duplicated case has (p\geq23/64), which is strictly above the needed rounding threshold (41/128); all simple cases have (p\geq3/8).
5. For (C=9), the duplicated case again has (p\geq23/64>89/256); the weakest simple estimate is (p\geq93/256>89/256).
6. For (C=10), the graph has cut rank (q=9), and Section 8 gives (p\geq99/256>3/8) in both near-simple types.
7. For (C\geq11), Section 9 gives (p\geq25/64>3/8).

The arithmetic in the exceptional rounding steps is correct: for (C=7), (7(128A_4)\leq9580), while the next integer numerator (1369) would give (9583); for (C=8), (7(256A_4)\leq19154<19159=7\cdot2737); for (C=9), the duplicated case gives (7(512A_4)\leq38308<38311=7\cdot5473), and the weakest simple case gives the stronger (38307).

## Adversarial checks of the nontrivial graph steps

- **Multiplicity lemma.** If two parallel-pair triangle events are distinct, each has probability (1/4) and their intersection has probability at most (1/8), so their union has probability at least (3/8). If all such events coincide, the affine event determines its unordered pair of nonzero forms. Three copies of one form create a frequency triangle all carrying the companion form, giving bad probability (1/2). The argument excluding simultaneous duplication of both companion forms is algebraically valid. Thus (p<3/8) forces (m\geq14).
- **Conditional triangle lemma.** Conditional on the duplicated edge form (u) being zero, the remaining forms restrict to a uniform quotient of rank (q-1), because the restriction map has kernel exactly (langle u\rangle). The punctured-additivity lemma really does extend across the two omitted frequencies, so the absence/equality of all triangle events forces the quoted low-dimensional contradiction. The affine-subspace union calculation yielding (7/32) in rank at least six is valid: two codimension-three events with four-dimensional combined normal space cover (3/16), and a third event not contained in their union leaves at least one quarter of itself, namely (1/32), uncovered.
- **Simple (C=7,8,9) counts.** A simple seven-edge local graph has rank at least four. A rank-four one is either connected on five active vertices or (K_4+K_2); this justifies the isolation inequality. The stated bounds on isolating hyperplanes follow from affine containment of the incident frequency labels. The (K_4) counts and bridge corrections are used only as upper bounds, and all directions are correct. In particular, the completion used for the sole-bridge (C=9) case preserves rank on planes avoiding the replaced frequency and cannot lower an original rank-four plane below four; the universal simple-seven-edge lower bound forces equality.
- **Rank-nine near-simple case.** Two disjoint local cycle spaces span the six-dimensional global cycle space, so no edge outside the union can lie in any cycle and all four such edges are bridges. If three rank-four hyperplanes shared a frequency line, their four-point complements are pairwise disjoint, and support considerations show that the third cycle space increases the sum by at least two, contradicting global cycle dimension six. The exceptional rank-three analysis correctly uses that the local graph must be (K_4) plus the unique duplicate. I found no omitted bridge number or rank pattern.
- **Rank at least ten.** The double count

\[
\sum_H2^{-r_H}=\frac{15+3N_2+N_3}{128}
\]

is exact: a nonempty cycle support of frequency rank (2,3,4) lies in respectively (3,1,0) nonzero frequency hyperplanes. The rank-two cycle supports form a sum-free set even in the unique-duplicate case. Hence (N_2\leq2^{\beta-1}) and (N_2+N_3\leq2^\beta-1), producing the asserted (39/64) upper bound on the good probability.

## Relationship to reconstruction records

The proof-blind reconstructions marked incomplete establish only that those independent contexts stopped before deriving the candidate's class-count-dependent graph estimates. In particular, `RECON_WORK_v5.md` observes that local equality (A(H)=5) can occur for several local class counts. That observation does not attack the candidate: the candidate never asserts a universal strict local deficit. Its positive loss is an assignment-wise global/local incompatibility event measured by (p), and Sections 4--9 bound that event using the global labelled class graph.

Accordingly, the exact proof-aware diagnostic is:

> No universal positive **local-score** deficit exists in the cited equality cells, but none is needed. The candidate supplies a universal positive **paired optimization loss**, with enough probability (plus exact dyadic rounding in the only tight cases), for every middle global class count. I found no counterexample or unproved middle-range assertion in the written proof.

## Remaining scope warning

This verdict concerns only `ALL-LOW-CONNECTED-001 v2`. It must not be promoted as the target theorem, and it cannot by itself resolve `S-0001`: one still needs a valid argument reducing every none-sharp all-separated projection to this contract or separately handling disconnected graphs, (C>16), and local nonsharp scores in ((5,81/16)). The present truth check neither supplies nor assumes such a reduction.
