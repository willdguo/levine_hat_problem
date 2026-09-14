# Independent derivation and finite-coverage reduction — v1

Status: candidate. No execution outcome is assumed in this document.

## 1. Pointwise deficit

For any set S of frequencies, retaining both endpoints at each frequency, define

`T_S(e,x)=sum_(a in S,b in F_2) e_c(a,b) L_(a,b)(x)`

and

`F_S(e)=sum_(a in S) (e_c(a,0) OR e_c(a,1)) - max_x T_S(e,x)`.

At each frequency, the term preceding the maximum is the greatest contribution possible if that frequency could choose its row independently. Its difference from the actual contribution is zero unless exactly one endpoint class bit is one and the chosen row makes that token zero. Thus `F_S(e)` is the minimum, over the sixteen rows, of a sum of nonnegative zero-or-one losses. It is a nonnegative integer. If `S` is contained in `S'`, then pointwise `F_S(e)<=F_S'(e)` because adding nonnegative losses cannot decrease their minimum.

All-separated means the two endpoint bits at each frequency are distinct independent fair class bits. Consequently their OR has expectation `3/4`, irrespective of identifications at other frequencies. For `N=|S|`,

`E max_x T_S(e,x)=3N/4-E F_S(e)`.

At all fifteen frequencies, the desired bound is therefore exactly `E F_full>=9/16`. Any partial partition with `E F_S>=9/16` discharges all its permitted extensions: growing classes preserves its existing bits; genuinely new classes have independent fair bits; the marginal distribution of old bits is unchanged; and the preceding pointwise inequality holds for every full bit assignment.

## 2. Exact evaluation on a partial partition

Let C be the number of classes currently present. Every row has exactly one token with L equal to one at each frequency, so `sum_c T_S(1_c,x)=N`. Complementing every class bit gives `T_S(1-e,x)=N-T_S(e,x)`. Pair each assignment with its complement, using as representatives the `2^(C-1)` assignments whose last class bit is zero. Write `R(e)=max_x T_S(e,x)-min_x T_S(e,x)` and let Rsum be the sum of R over those representatives. The sum of the two maxima in each complementary pair is `N+R(e)`. Hence

`E F_S=N/4-Rsum/(2*2^(C-1))`.

The precise integer pruning test is

`8*Rsum <= (4N-9)*2^(C-1)`.

It is equivalent to `E F_S>=9/16`, including equality. Enumerating representatives in binary reflected Gray order changes one class bit at a time. Precomputing the sixteen contributions of each class and adding or subtracting that class vector therefore produces the original shared-bit row scores exactly. No independence of frequencies or hyperplanes is used.

## 3. Complete extension objects

Keep the seed class names fixed. Traverse outside tokens in the order `(8,0),(8,1),...,(15,0),(15,1)`. When C names are present, a token can use any name `0,...,C-1` or the one new name C. If new, increase the name count. For the second token of a frequency, exclude precisely the first token's name. This restricted-growth representation is a bijection between permitted extension equivalence relations and traversal leaves: given an extension, rename its genuinely new classes by first appearance in this outside scan. Conversely, every leaf has nonempty classes, preserves all seed equalities and inequalities, separates each outside pair, and makes no other restriction. Final class counts are exactly covered from r to r+16; an individual count need not be realizable through every partial branch.

For independent counting, let `B(C,k;j)` be the number of canonical completions using k further frequency pairs and ending with j classes. Then `B(C,0;j)` is one if j=C and zero otherwise, and

`B(C,k;j)=C(C-1) B(C,k-1;j)+2C B(C+1,k-1;j)+B(C+2,k-1;j)`.

The three cases are respectively two distinct existing names; one new name at either endpoint and one existing name; and two distinct new names. These are disjoint and exhaustive. This recurrence counts every final class count separately. A pruned branch may be credited its entire B vector only after the proven integer inequality succeeds.

## 4. First-pair symmetry and accounting

The row translation `x -> x+(0,0,0,1)` leaves every H token function unchanged and swaps the two token functions at all outside frequencies. It therefore preserves the score and the literal seed, while reversing all outside endpoint pairs. At frequency 8, a branch with two distinct existing names `(u,v)` is in bijection with `(v,u)`. A branch with a new first name and an existing second name is in bijection with the branch having those roles reversed; canonicalize new names after the swap. The correspondence preserves every final class count.

It is therefore sufficient to visit first pairs with `u<v`, multiplying coverage credits by two unless the pair introduces two new names. The two-new-name branch is carried to itself after exchanging those new names and is visited with weight one. No further quotient is applied. Thus the first-pair coefficients after weighting are exactly `r(r-1),2r,1`, matching the independent counting recurrence.

All later pairs use the full restricted-growth traversal. At each visit either (i) the exact partial test discharges the entire subtree, (ii) a full-depth leaf fails that test and is recorded separately, (iii) a bounded attempt stops and credits the entire current subtree as unresolved, or (iv) the node is partitioned into its canonical children. These alternatives justify conservation of all B counts separately by final class count. Conservation alone does not discharge unresolved or failed leaves.

## 5. Remaining obligation

To finish the contracted nine universal inequalities by this method, every one of the nine seed searches must terminate with all its B counts discharged, zero unresolved counts, and zero failed-leaf counts, and the implementation and arithmetic must be checked against the preceding definitions. An incomplete bounded attempt establishes only the portions actually discharged. No claim that this obligation has been met is made here.
