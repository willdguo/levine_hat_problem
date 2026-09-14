# MANY_CLASSES adversarial deliverable v3

Status: **self-audited**. Same-context analytic gadget test, zero independent-wave credit. No new mathematical execution, children, web, or other route contents were used. The only new external input was `ADVERSARIAL_CONTINUATION_v3.md`; the original permitted bundle and personally created artifacts remain the complete context. Early reasoning is recorded in `ADVERSARIAL_EARLY_ARGUMENT_v3.md`.

## Exact result and scope

A structured perturbation of the doubled family does eliminate every neutral merge, but it does not obstruct weak compression. The explicit all-separated none-sharp ten-class partition G below has exact A4=10603/1024. Every one of its 36 permitted merges changes the score strictly: 21 decrease it and 15 increase it.

The construction absorbs the two Q singleton classes into P and R, making the formerly improving P--R merge forbidden, then splits a doubled leaf class to restore C=10. This changes the incidences and preserves the original independent-bit interpretation. Its failure is caused by new improving leaf mergers, not by the old neutral-Q lemma. The C>=10 upper-bound conjecture, weak compression statement, and S-0001 remain unresolved.

## The complete partition

Use frequencies (v,t) in F_2^3 x F_2, let q=(0,1), and fix a nonzero a in F_2^3. Define ten nonempty classes:

    P = {((a,0),0), ((a,1),0), (q,0)};
    R = {((v,t),0): v!=0,a, t in F_2} union {(q,1)};
    A_0 = {((a,0),1)};
    A_1 = {((a,1),1)};
    B_v = {((v,0),1), ((v,1),1)} for each of the six v!=0,a.

The class sizes are 3,13,1,1,2,2,2,2,2,2, totaling thirty. At every frequency its endpoints lie in different classes. In the class graph, P--R is the q edge, P--A_0 and P--A_1 are the two a edges, and every R--B_v edge occurs twice.

## All fifteen hyperplane restrictions are nonsharp

If a hyperplane H does not contain q, it contains one frequency from each doubled pair and no q. Its restriction has nine classes: P,R,one A_i,and all six B_v. This exceeds the catalog maximum six.

If q is in H, its quotient H/<q> is a rank-two subspace with three nonzero points. If a lies in that subspace, the restriction has six classes P,R,A_0,A_1 and two B_v. Its repeated R--B_v edges exclude the only six-class sharp template T4, which has no repeated endpoint pair.

If a does not lie in that quotient subspace, the restriction has five classes P,R and three B_v. The class R contains seven tokens, while the only five-class sharp templates T2 and T3 have every class of size at most four. Thus this case is nonsharp as well. Class count, class size, and repeated unordered endpoint-pair multiplicity survive all catalog operations. These cases cover all fifteen hyperplanes.

## Exact score and all permitted merges

The following table is exhaustive. Its proof is supplied below.

| Permitted merge | Number | Resulting A4 | Original minus resulting A4 |
| --- | ---: | ---: | ---: |
| P with B_v | 6 | 5292/512 | 19/1024 |
| R with A_i | 2 | 5281/512 | 41/1024 |
| A_0 with A_1 | 1 | 5301/512 | 1/1024 |
| A_i with B_v | 12 | 5305/512 | -7/1024 |
| B_v with B_w, v+w=a | 3 | 5307/512 | -11/1024 |
| B_v with B_w, v+w!=a | 12 | 5283/512 | 37/1024 |

There are nine forbidden unordered pairs: P--R, the two P--A_i pairs, and the six R--B_v pairs. The table has 36 entries by multiplicity and, with those nine forbidden pairs, accounts for all 45 unordered pairs of ten classes.

The subgroup of GL(3,2) fixing a acts transitively on the six other v, on the three pairs summing to a, and on the twelve remaining unordered pairs. Its lifts (v,t)->(Tv,t) preserve G. A shear (v,t)->(v,t+ell(v)) with ell(a)=1 exchanges A_0,A_1 while preserving every other class. These are actual linear frequency transformations and leave endpoint b labels unchanged; hence they preserve scores. This justifies the stated six orbits without assuming arbitrary orientations equivalent.

## Complete hand-counted subset statistics

Let p,r,s,t be the independent bits on P,R,A_0,A_1. The six B_v bits specify a uniform subset S of F_2^3 minus {0,a}; put m=|S|, k=s+t, and

    w_S(x)=|{v in S:v dot x=1}|,
    h0=min_{x!=0, a dot x=0} w_S(x),
    h1=min_{a dot x=1} w_S(x),
    I=1 if a is not in span(S), and 0 otherwise.

Partition the six available points into their three pairs {v,v+a}. Let n1 count those pairs containing exactly one point of S. The following table covers all 64 subsets. A line means the three nonzero points of a rank-two subspace.

| Shape of S | Count | m | h0 | h1 | I | n1 |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| empty | 1 | 0 | 0 | 0 | 1 | 0 |
| singleton | 6 | 1 | 0 | 0 | 1 | 1 |
| pair summing to a | 3 | 2 | 0 | 1 | 0 | 0 |
| other pair | 12 | 2 | 1 | 0 | 1 | 2 |
| line avoiding a | 4 | 3 | 2 | 0 | 1 | 3 |
| basis summing to a | 4 | 3 | 2 | 1 | 0 | 3 |
| other basis | 12 | 3 | 1 | 1 | 0 | 1 |
| complement of a pair summing to a | 3 | 4 | 2 | 2 | 0 | 0 |
| complement of another pair | 12 | 4 | 2 | 1 | 0 | 2 |
| complement of a singleton | 6 | 5 | 3 | 2 | 0 | 1 |
| all six points | 1 | 6 | 4 | 3 | 0 | 0 |

For pairs, their common annihilator has a dot x=0 precisely when their sum is a. For a basis, the three weight-one rows are its dual basis: if the basis sums to a they all have a dot x=1, whereas otherwise exactly one has a dot x=0. The four lines avoiding a are the planes not containing a. A three-set containing a whole {v,v+a} pair and one other point is one of the twelve other bases; the eight remaining three-sets split into the four lines and four bases summing to a. Complements use that the full six-point set has weights four on the three nonzero a-orthogonal rows and three on the other four rows. These observations prove every entry.

## Row optimization with the original bits

Rows are (x,epsilon), where epsilon is the q evaluation. For epsilon=1 the total maximized over x is

    m+6r+2p+max(s,t).

For epsilon=0, separate x=0 and nonzero rows with a dot x equal to zero or one. Comparing these branches using the preceding complete table gives the following full maxima F_pr(S,s,t):

    F00 = 2m+k;
    F10 = 2m+max(k,2I) + 1_{S empty} max(s,t);
    F01 = 9+2m+max(k-2h0,-2-2h1);
    F11 = 9+2m+max(k-2h0,-2h1).

The only strict improvement from the epsilon=1 branch beyond these epsilon=0 maxima occurs when p=1,r=0,S is empty; it is the displayed max(s,t) term. For F01 the zero x row is no larger than the nonzero a-orthogonal maximum. For F11 the same holds; the competing epsilon=1 branch is no larger, which follows by substituting the eleven table rows and k=0,1,2. Thus zero and every other row are retained, and no independent row-bit relaxation is used.

Writing g_pr for the average over s,t, the table gives

    E_S g00 = 7,
    E_S g10 = 1887/256,
    E_S g01 = 211/16,
    E_S g11 = 887/64.

For explicit arithmetic, put Fminus=E_k max(k-2h0,-2-2h1) and Fplus=E_k max(k-2h0,-2h1), where k has probabilities 1/4,1/2,1/4. In the eleven table rows, respectively,

    Fminus = (1,1,1,-1,-2,-3,-1,-3,-3,-5,-7),
    Fplus  = (1,1,1, 0, 0,-2,-1,-3,-2,-4,-6).

Their count-weighted sums are -116 and -73. Also sum I=23 and Pr(S empty)=1/64. Hence g10 averages 7+23/64+3/256, and g01,g11 average 15-116/64 and 15-73/64. Finally

    A4(G) = (7+1887/256+211/16+887/64)/4 = 10603/1024.

## Exact merge calculations

For independent bits e_i,e_j, merging their classes conditions on e_i=e_j. If sigma_i=2e_i-1, the merged-minus-original expected score is exactly E[F sigma_i sigma_j]. This identity follows from the equal-bit indicator (1+sigma_i sigma_j)/2 and its probability 1/2. All calculations below use this identity and the preceding full maximum, with no sign assumption.

Let Dp=g10+g11-g00-g01. Its values in the eleven subset-table rows are

    Dp=(7/4,1,0,2,3,1,0,0,1,1,1).

For any fixed v!=0,a, transitivity makes the orbit average of 2*1_{v in S}-1 equal to (m-3)/3. The count-weighted sum of Dp times this factor is -19/4. Consequently the P--B_v merged-minus-original difference is (-19/4)/(64*4)=-19/1024.

For merges involving A_i, let delta_pr be the expected increment when s changes from zero to one, averaging t only. Then delta00=1; delta10=1-I except that it is 1/2 on the empty set; delta01 is zero only on the line-avoiding-a row and is one elsewhere; delta11 is one exactly when h0<=h1 and zero otherwise. The count-weighted sum of delta01+delta11-1-delta10 is -41/2. This gives the R--A_i difference (-41/2)/(64*8)=-41/1024.

Let H=delta00+delta10+delta01+delta11. Its eleven values are

    H=(7/2,3,4,2,1,3,4,4,3,3,3).

The count-weighted sum of H times (m-3)/3 is 7/2. Thus the A_i--B_v difference is (7/2)/(64*8)=7/1024. Merging A_0,A_1 changes only the empty-S,F10 contribution: E max(s,t) changes from 3/4 to 1/2, yielding (-1/4)/(64*4)=-1/1024.

For B_v--B_w, the terms linear in m cancel under the merge. The remaining subset statistic is

    J=I+(3/4)1_{S empty}+Fminus+Fplus
      =(15/4,3,2,0,-1,-5,-2,-6,-5,-9,-13).

For pairs v+w=a, the average sigma_v sigma_w over the three such pairs is (3-2n1)/3. For the twelve other pairs the corresponding average is ((m-3)^2-3+n1)/6. The latter follows by subtracting the three special pairs from the sum over all fifteen pairs, namely ((2m-6)^2-6)/2. The count-weighted sums of J times these two factors are 11/4 and -37/4. Hence the merged-minus-original differences are respectively 11/1024 and -37/1024. This proves all table entries.

## Materially different next test

The construction blocks the earlier improving P--R merge and eliminates all neutral mergers, but it creates improving A_i--B_v and B_v--B_w mergers. It therefore supplies an exact test case for any attempted strict-loss gadget and shows which new incidences must be controlled.

A finite extension can attach the two q endpoints to every ordered pair of distinct inherited core classes and split one actual token from a class to restore C=10. This is a fixed structured family, unlike the completed generic random search. A new named source/runner/plan must be reviewed and registered before any such enumeration; no execution is included here. A complete counterexample still requires strict loss at every permitted merge. The present gadget is not one, and no route closure or promotion is claimed.
