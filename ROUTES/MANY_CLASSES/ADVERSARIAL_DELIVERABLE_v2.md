# MANY_CLASSES adversarial deliverable v2

Status: **self-audited**. Same-context adversarial continuation, no independent-wave credit. Proof-only; no mathematical execution. The only new external input is `ADVERSARIAL_CONTINUATION_v2.md`, SHA-256 `3482e3d4e7010f747106a1896b6dd84980f05bc289c484719083f8fd56ad4777`; all other inputs are the original permitted bundle and this worker's personally created artifacts. No constructive output or other live route was read.

## Exact question and verdict

The bounded proposed compression statement is: every all-separated none-sharp partition with C>=10 admits a merge of two nonadjacent class vertices that does not decrease A4.

The complete permitted-merge analysis of the explicit pi10 from `ADVERSARIAL_DELIVERABLE_v1.md` does **not** refute this statement. Pi10 has exactly 37 permitted merges. Twenty-one strictly decrease its score; the other sixteen preserve it exactly. No permitted merge strictly increases its score. Its C=11 refinement pi11 has the known strictly improving P--R merge back to pi10, so it is also not a counterexample.

Thus pi10 refutes a stronger assertion that every admissible high-class partition has a strictly improving merge. It provides no refutation of weakly nondecreasing compression. Both that mechanism and S-0001 remain unresolved.

## Exhaustive classification of permitted merges of pi10

Use the ten classes U, B_v (seven nonzero v), Q_0,Q_1 as defined in v1. The fifteen graph edges consist of two U--B_v edges for every v and the single Q_0--Q_1 edge. A merge preserves all separation exactly when its two vertices are nonadjacent.

The full list therefore consists of:

* Twenty-one unordered B_v--B_w pairs, v!=w.
* Sixteen Q_i--K pairs, where i is 0 or 1 and K is one of U and the seven B_v.

There are no others: the seven U--B_v pairs and Q_0--Q_1 are forbidden. Indeed 21+16+7+1=45 is the total number of unordered pairs of ten classes.

The exact score comparison is

| Permitted merge type | Number | Resulting A4 | Original minus resulting A4 |
| --- | ---: | ---: | ---: |
| B_v--B_w | 21 | 2661/256 | 19/512 |
| Q_i--K | 16 | 5341/512 | 0 |

The original pi10 has A4=5341/512 and is all-separated none-sharp by the full v1 proof. No sharpness assertion about merged outputs is needed for this compression test.

## Proof for all B_v--B_w merges

Merging B_v and B_w preserves the doubling construction from v1. Its rank-three core still has one class U for all b=0 endpoints, now one size-two b=1 class and five singleton b=1 classes. In the subset notation of v1, its active subset S is uniform among the 64 subsets in which either both v,w are present or both absent. Its score remains 11/2-E[t(S)]/2.

Let T_k be the sum of t(S) over all k-element subsets. From the proved v1 table,

    T_0=T_1=T_2=0, T_3=28, T_4=42, T_5=42, T_6=21, T_7=4.

GL(3,2) acts transitively on ordered pairs of distinct nonzero points and leaves t(S) invariant. Consequently the fraction of the weighted sum T_k for which v,w have equal membership is

    f_k = [k(k-1)+(7-k)(6-k)]/(7*6).

One direct double-counting proof sums over every ordered distinct pair for each S: there are k(k-1)+(7-k)(6-k) equal-membership pairs; transitivity makes the weighted contribution the same for each of the 42 ordered pairs. This does not assume that arbitrary same-size subsets are isomorphic.

Thus the total t(S) over the 64 allowed subsets is

    28(3/7)+42(3/7)+42(11/21)+21(5/7)+4 = 12+18+22+15+4=71.

The merged core score is

    11/2 - 71/128 = 633/128.

Its graph is connected and has seven vertices, so its row score is constant exactly when all seven independent bits agree, with probability 1/64. Applying the v1 doubling lemma gives

    2(633/128)+1/2+(1/64)/4 = 2661/256.

The original score exceeds this by (5341-5322)/512=19/512. The proof applies to every B_v--B_w pair, not merely a selected pair.

## A general neutral-merge lemma for doubled partitions

Let D(rho) be the doubled partition from the v1 lemma, with the two additional singleton classes Q_0,Q_1. For any inherited class K, merging either Q endpoint class with K leaves A4 unchanged. This statement does not require the inherited class graph to be connected.

For fixed inherited bits let M be the rank-three optimum, N the number of selected rank-three tokens, and E the event 2M=N. Before merging, the score is max(2M+e_Q1,N+e_Q0), and its expectation is

    2 A3(rho)+1/2+Pr(E)/4.

If Q_0 is merged with K, then e_Q0=e_K and Q_1 remains independent. The maximum is

    2M+e_Q1 + 1_E 1_{e_K=1,e_Q1=0},

because 2M-N is a nonnegative integer. Its expectation is

    2 A3(rho)+1/2+Pr(E and e_K=1)/2.

If Q_1 is merged with K, the analogous expression is

    2 A3(rho)+1/2+Pr(E and e_K=0)/2.

The event E means every original frequency's endpoint bits agree. Complementing every inherited bit is a probability-preserving involution, preserves E, and exchanges e_K=0 with e_K=1. Therefore each joint probability is Pr(E)/2, proving exact equality with the unmerged score in both cases. Merging a Q endpoint with an inherited class is always permissible because they are nonadjacent before merging.

Applying this lemma to rho8 proves all sixteen neutral entries in the table. It also shows that no unmodified doubled construction D(rho) can be an all-strict-loss witness against existential compression: it always supplies these neutral merges.

## Next exact obstruction, not a completed counterexample

The neutral-merge lemma identifies a specific defect in the witness family. If one Q singleton has already been merged into an inherited class, the resulting partition is no longer literally D(rho); the blanket guarantee no longer applies. In a connected core, merging the other Q singleton into another inherited class forces both q endpoint bits equal on the constant-row event and removes the previous positive tie contribution, so those further merges strictly lower the score. But retaining C>=10 after this first neutral merge requires a core with at least nine classes, and its inherited permissible merges must also be controlled. The known rho9 is unsuitable because its P--R merge improves its score.

A bounded exact discovery proposal is being supplied separately under `EVIDENCE/MANY_CLASSES`. No discovery run is included in this deliverable. A strict-loss witness would require a complete admissible partition, exact score, and strict comparison for every permitted merge; even that would refute only this compression mechanism. No route closure or promotion is claimed.
