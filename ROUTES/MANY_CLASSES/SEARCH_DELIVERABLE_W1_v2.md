# MANY_CLASSES constructive W1 frozen deliverable v2

Version note: v2 preserves the complete v1 theorem and adds the exact eighteen-class obstruction in Section 7. The obstruction patch had completed in the working v1 file immediately before root's instruction to use a separate version arrived. The pre-patch v1 was then restored by reversing that exact patch, and this v2 retained the added obstruction. No mathematical execution occurred.

Claim status: **self-audited**. No independent audit, promotion, or mathematical execution is claimed. This is a complete theorem for a proper high-class range, not completion of the assigned `C>=10` subtarget or S-0001.

## Theorem MC-W1-19

For every all-separated S-0001 partition of the thirty labelled tokens with at least nineteen nonempty global classes,

`A4(pi) <= 171/16 - 57037/8388608 < 171/16`.

All orientations, parallel edges, disconnected class graphs, and singleton classes are included. The theorem does not require the none-sharp hypothesis. In particular it eliminates the entire range `19<=C<=30` in the remaining none-sharp problem. The range `10<=C<=18` remains unresolved by this deliverable.

## 1. Inputs and dependencies

The actual mathematical inputs are exactly the six files recorded in `INPUT_MANIFEST_W1_v1.md`, with SHA256 hashes:

| Input | SHA256 |
|---|---|
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `SEARCH_BRIEF_W1_v1.md` | `b0091e5a8e6fc359757f9ffcfe2e847b301b46fbed4d6e5c6a2db9e78c713ba4` |
| `BASELINE_AUDIT_AC0001.md` | `74d5cd5f4fa40855e0825a07399af7a7bb8b2122a7f6b52b377296645500ee79` |
| `BASELINE_FAILED_F0001.md` | `f247c09a7c6d0a988d746e752a7762092a947590cf5dd1e1f5e10f3635105911` |
| `BASELINE_PROVED_P0001.md` | `f9b4e05f3e791535c36de88c77a647787a2ca2338c87f497b262ac7fb2dccc6a` |
| `KILL_DELIVERABLE_v1.md` | `e69d3d3487e748bd709b330e0adc225393f12336a4f3d0b05cb6496e38eecb4b` |

All names except `STATEMENT.md` are relative to `ROUTES/MANY_CLASSES/`. The proof below depends mathematically only on the definitions and all-separation condition in S-0001, together with elementary finite Fourier analysis and counting proved below. In particular it does not use the external rank-three gap theorem, an unprovided connectedness reduction, any selected-case result, or monotonicity under splitting or merging. The preliminary kill supplied a method warning only. Personally created W1 manifest and early-argument files were also created; no further mathematical inputs were read. No child was spawned.

## 2. Independent class signs and the row-averaged code

Put `r=30-C`, and give each class an independent uniform sign `s_c=2e_c-1`. For a token `t=(a,b)`, write `q_t=(-1)^b`, and put

`h_c(x)=sum_{t=(a,b) in c} q_t (-1)^(a dot x)`,

`Z_x=sum_c s_c h_c(x)`.

Expanding `e_c L_(a,b)(x)` and cancelling the two opposite token characters at every frequency gives

`sum_t e_(c(t)) L_t(x) = 15/2 + (1/4)sum_c |c|s_c - Z_x/4`.

The middle term is constant in the row and has mean zero. The joint law of all signs is invariant under their simultaneous negation. Consequently

`A4(pi)=15/2+(1/4) E_s max_{x in F_2^4} Z_x`.                 (2.1)

Choose one reference frequency in each class. Let `D` be the linear span in `F_2^4` of all differences between a frequency in a class and its reference frequency, and put `s=dim D`. This use of `s` as an integer is distinct from the class signs `s_c`. If `r>0`, all-separation ensures two tokens in the same class have distinct frequencies, so `1<=s<=4`.

Now let `X` be a uniform row, independently of all class signs, and define thirty token signs

`Y_t=q_t s_(c(t)) (-1)^(a_t dot X)`.

The linear map from the `C+4` input bits to the thirty token bits has rank `C+s`: reference columns are independent on their class coordinates, while subtracting them leaves exactly the frequency-difference space `D`. Thus the token-bit law is uniform on an affine binary code of codimension `r-s`. Its annihilator is the vector space

`U={u in F_2^30: every class meets supp(u) evenly, and XOR_{t in supp(u)} a_t=0}`.

It has dimension `r-s`. Every nonzero word in `U` has even weight at least four. A word of weight two would require two tokens in the same class with equal frequencies, contradicting separation. Also every word is supported on nonsingleton classes. These classes contain at most `2r` tokens, because `n<=2(n-1)` for every `n>=2`. Write `W_j` for the number of words of weight `j` in `U` and `N=|U|-1`.

For any function `F` of thirty signs, finite character orthogonality therefore gives

`E F(Y)=sum_{u in U} epsilon_u E[F(B) product_{t in supp(u)} B_t]`,       (2.2)

where the `B_t` are thirty fully independent uniform signs and `epsilon_u=(-1)^(sum_t b_t u_t)`. To verify the formula directly, the density of the affine-code law relative to the uniform thirty-sign law is `sum_{u in U} epsilon_u product_{t in supp(u)} B_t`: this sum is `|U|` on the affine code and zero elsewhere. Equation (2.2) retains every orientation through `epsilon_u`; taking its absolute value below is a proved relaxation.

## 3. A finite stop-loss certificate

For every assignment of the original class signs,

`max_x Z_x <= 8+sum_x (Z_x-8)_+`.

Averaging over the sixteen rows and the class signs, using their true joint law, gives

`E max_x Z_x <= 8+16 E (sum_t Y_t-8)_+`.                    (3.1)

There is no independence assertion between different rows.

Let `f(B)=(sum_t B_t-8)_+`, and denote its Fourier coefficient at any support of size `w` by `fhat_w`. For even `w>=2`, average over two signs belonging to that support first. If the sum of the remaining twenty-eight signs is `T`, their second difference is

`[f(T+2)+f(T-2)-2f(T)]/4=(1/2) 1_{T=8}`.

Here `f(t)=(t-8)_+` in the one-variable expression, and `T` is even, so no other value contributes. It follows that

`fhat_w=H mu_(w-2)`,  where

`H=(1/2)P(B_1+...+B_28=8)=13123110/2^29`,

`mu_j=E[B_1...B_j | B_1+...+B_28=8]`.

Conditionally there are eighteen plus signs and ten minus signs. Therefore

`binom(28,j) mu_j = [z^j](1+z)^18(1-z)^10 = [z^j](1+z)^8(1-z^2)^10`.

The relevant exact coefficients are as follows. The symmetry `mu_(28-j)=mu_j` follows because the product of all twenty-eight conditioned signs is one.

| `j` | numerator `[z^j]` | denominator `binom(28,j)` |
|---:|---:|---:|
| 2 | 18 | 378 |
| 4 | -165 | 20475 |
| 6 | 468 | 376740 |
| 8 | -279 | 3108105 |
| 10 | -1522 | 13123110 |
| 12 | 4539 | 30421755 |
| 14 | -6120 | 40116600 |
| 16 | 4539 | 30421755 |
| 18 | -1522 | 13123110 |
| 20 | -279 | 3108105 |

These displayed integers come directly from the two binomial expansions; no computational run was used. In particular, for the supports `4<=w<=22` needed when `r<=11`,

`|mu_2|=1/21=:c4`,

`|mu_j|<=11/1365=:c6` for even `4<=j<=20`,

`|mu_j|<=13/10465=:c8` for even `6<=j<=20`.

The three constants satisfy `c4>c6>c8>0`. Equations (2.2) and (3.1) imply

`E max_x Z_x <= 8+16 fhat_0+16 H K`,                       (3.2)

where it is enough to bound the nonnegative quantity

`K=sum_{u in U, u!=0} |mu_(|u|-2)|`.

The independent stop loss is exactly

`fhat_0=2^(-30) sum_{k=0}^{10}(22-2k)binom(30,k)`

`        =176827484/2^30`.                                 (3.3)

For an explicit check of the numerator, the corresponding sum with weights `20-2k`, `0<=k<=9`, is `70809280`, and `sum_{k=0}^9 binom(30,k)=22964087`; adding twice this latter sum and `2binom(30,10)=60090030` gives `176827484`.

## 4. Uniform weight-four counts for class excess at most eleven

For a class with `n` tokens, its frequencies are distinct. For nonzero `d`, let `m_c(d)` count its unordered frequency pairs of difference `d`. Then

`sum_d m_c(d)=binom(n,2)`,  and  `m_c(d)<=floor(n/2)`.

Let `Q_c` count the four-element frequency subsets in that class whose XOR is zero. Every such subset has four triples determining the missing frequency uniquely, so

`Q_c<=floor(binom(n,3)/4)`.                                 (4.1)

A weight-four word of `U` is either a zero-XOR quadruple inside one class or a pair in each of two classes with the same difference. Consequently

`W4=sum_c Q_c+sum_{c<d} sum_v m_c(v)m_d(v)`.                 (4.2)

Write `r_c=n_c-1` for nonsingleton classes only. If all their sizes are at most four, put `k=#{c:r_c=3}`. Every cross term in (4.2) is at most `r_c r_d`, except that a pair of size-four classes has upper bound twelve rather than nine. A size-four class contributes at most one internal quadruple; smaller classes contribute none. For completeness, the bounds on cross terms for size pairs `(2,2),(2,3),(2,4),(3,3),(3,4),(4,4)` are respectively `1,1,2,3,6,12`; they follow immediately from the pair counts and the per-difference maxima. Hence

`W4<=binom(r,2)-sum_c binom(r_c,2)+3binom(k,2)+k`

`   <=binom(r,2)-2k+3binom(k,2)`.                           (4.3)

For `r<=7`, one has `k<=2`, so this is at most `binom(r,2)`. The same bound remains valid for `r<=7` when there is a larger class: choose a largest class of size `a+1>=5`, put `b=r-a`, apply (4.1) to it, use the already established small-remainder bound, and bound its cross terms by `floor((a+1)/2)binom(b+1,2)`. All needed checks are the following table; the displayed bound is the maximum over the allowed `a>=4` at that row of `r`.

| `r` | upper bounds for successive `a=4,...,r` | `binom(r,2)` |
|---:|---|---:|
| 4 | 2 | 6 |
| 5 | 4, 5 | 10 |
| 6 | 9, 8, 8 | 15 |
| 7 | 17, 15, 11, 14 | 21 |

This proves `W4<=binom(r,2)` for every `r<=7`.

Now suppose `r<=11`. If all classes have size at most four, (4.3) and `k<=3` yield `W4<=58`. Otherwise choose a largest class of size `a+1>=5`; the remaining excess is at most `11-a<=7`, so the proved small-excess bound applies. The following uniform bounds result:

| `a` | internal bound `floor(binom(a+1,3)/4)` | remaining bound `binom(11-a,2)` | cross bound `floor((a+1)/2)binom(12-a,2)` | total |
|---:|---:|---:|---:|---:|
| 4 | 2 | 21 | 56 | 79 |
| 5 | 5 | 15 | 63 | 83 |
| 6 | 8 | 10 | 45 | 63 |
| 7 | 14 | 6 | 40 | 60 |
| 8 | 21 | 3 | 24 | 48 |
| 9 | 30 | 1 | 15 | 46 |
| 10 | 41 | 0 | 5 | 46 |
| 11 | 55 | 0 | 0 | 55 |

Using the budget `11-a` instead of the actual smaller remainder only increases these nonnegative bounds. We have proved

`W4<=83` whenever `r<=11`,                                 (4.4)

and the stronger `W4<=58` if every class has size at most four.

## 5. The three frequency-rank cases

If `r=0`, then `U={0}` and `K=0`. Assume henceforth `1<=r<=11`.

### Case A: `s>=3`

The dual dimension is `r-s<=8`, so `N<=255`. From (4.4) and the coefficient bounds,

`K<=W4 c4+(N-W4)c6`

` <=83/21+172(11/1365)=2429/455`.                            (5.1)

This inequality uses only `c4>=c6`, so substituting upper bounds for `W4` and `N` has the correct direction.

### Case B: `s=2`

Every class is contained in a coset of the four-element difference space, and hence has size at most four. Let `l,h,k` count its classes of sizes two, three, four. Then

`l+2h+3k=r<=11`.

Label the three nonzero difference vectors `p,q,v`. A size-two class contributes `(1,0,0)` to its pair counts, in some order; a size-three class contributes `(1,1,1)`; a size-four class contributes `(2,2,2)`. Write `M_p,M_q,M_v` for the total pair counts and `M=M_p+M_q+M_v=r+h+3k<=22`.

A size-four class is a complete affine two-plane, so its four frequencies XOR to zero. Thus a weight-six word cannot have four tokens in one class and two in another: the latter pair has nonzero XOR. Nor can six tokens lie in one class. The only weight-six words use pairs in three distinct classes, with the three distinct differences `p,q,v`. Inclusion-exclusion on whether two selected pairs came from the same class gives the exact identity

`W6=M_p M_q M_v-(h+4k)M+2h+16k`.                            (5.2)

Indeed the three pairwise equal-class corrections contribute `hM+4kM`; their common intersections contribute `2h+16k` after inclusion-exclusion.

By the arithmetic-geometric mean inequality, `M_p M_q M_v<=M^3/27`. Also `h+4k>=M-11`, and `2h+16k<=(16/3)(2h+3k)<=176/3`. Therefore

`W6<=M^3/27-M^2+11M+176/3<=5698/27<212`.                    (5.3)

The middle polynomial is increasing: its derivative is `(M-9)^2/9+2>0`, and `M<=22`. Using the harmless weaker integer bound `W6<=212`, the size-four result `W4<=58`, and `N<=2^9-1=511`, gives

`K<=58 c4+212 c6+241 c8`

` <58/20+212/120+241/800=11923/2400<5<2429/455`.             (5.4)

The replacements are valid because `c4>c6>c8`: write the bound first as `N c8+W4(c4-c8)+W6(c6-c8)`.

### Case C: `s=1`

Every nonsingleton class has exactly two tokens, with the same nonzero frequency difference. There are `r` such classes. An even-per-class dual support selects whole pairs, and its frequency XOR is zero exactly when it selects an even number of pairs. Therefore `W4=binom(r,2)<=55`, `W6=0`, all other nonzero weights are at least eight, and `N<=2^10-1=1023`. It follows that

`K<=55 c4+968 c8<55/20+968/800=99/25<4<2429/455`.            (5.5)

This finishes every possible class count and difference rank with `r<=11`.

## 6. Exact conclusion

Combining (3.2), (3.3), and (5.1)--(5.5),

`E max_x Z_x <=8+176827484/67108864`

`                  +(13123110/33554432)(2429/455)`

`             =853812832/67108864`

`             =51/4-57037/2097152`.

For a direct arithmetic check, `13123110/455=28842`, `28842*2429=70057218`, and the numerator difference between `51/4` and the displayed fraction is `1825184=32*57037`. Equation (2.1) now gives

`A4(pi)<=171/16-57037/8388608`,

as claimed.

## 7. Remaining gap and an exact obstruction at eighteen classes

The assigned desired threshold is ten; the proved threshold is nineteen. Nothing here claims the missing nine class-count levels have been eliminated, and no statement here claims the full S-0001 target is proved or refuted.

The same stop-loss mechanism would suffice in any further range if one could prove the strictly stronger certificate

`sum_{u in U, u!=0} |mu_(|u|-2)| <=7096981/1312311`.          (7.1)

This is the exact unused allowance in (3.2). For `C>=10`, `r<=20`, but the dimension bound `dim U=r-s` can then be as large as nineteen, and the support can include weights twenty-eight and thirty. The corresponding coefficients have magnitudes `|mu_26|=1/21` and `|mu_28|=1`; the present crude counting estimates do not prove (7.1). A universal version of (7.1) is an unresolved sufficient condition, not a routine gap or a restatement claimed to have been solved.

In fact (7.1) already fails on the following fully specified admissible partition with `C=18`. This is a counterexample to that sufficient certificate, not to the target score bound.

Choose a basis `e1,e2,e3,e4` of `F_2^4`, let `D=span(e1,e2)`, and put `P=e3+D`, `Q=e4+D`. Make four size-four classes

`P_b={(a,b):a in P}`, `Q_b={(a,b):a in Q}`, for `b=0,1`.

Every token at the remaining seven nonzero frequencies is a singleton class. There are four large classes plus fourteen singleton classes, giving `C=18`, and complementary tokens are always in different classes.

This partition is none-sharp under the literal S-0001 catalog. If a hyperplane functional is nonzero on `D`, it meets each of `P,Q` in two frequencies. Its restriction therefore has four large-class intersections and six singleton classes, for ten classes. The three nonzero functionals vanishing on `D` have values on `(e3,e4)` equal to `(1,0)`, `(0,1)`, or `(1,1)`. In the first two cases one whole coset is included, giving two large classes and six singletons, for eight local classes. In the last case neither coset is included, giving fourteen singleton classes. Each sharp template has at most six nonempty classes; all allowed catalog actions preserve that count. Thus none of these fifteen restrictions is sharp.

Here `r=12`, the difference rank is two, and only the sixteen tokens in large classes can belong to dual words. In a size-four class, even subsets with frequency XOR zero have weight enumerator `A(z)=1+z^4`; each of the three nonzero XOR labels has enumerator `B(z)=2z^2`. The four-class zero-XOR enumerator is therefore

`sum_{u in U} z^(|u|) = [(A+3B)^4+3(A-B)^4]/4`

` =[(1+6z^2+z^4)^4+3(1-z^2)^8]/4`.

The first identity follows by the four-character orthogonality filter on the two-dimensional XOR-label group. Its coefficients give exactly

`W4=76`, `W6=192`, `W8=486`.

Consequently the nonnegative left side of (7.1) is at least

`76/21+192(11/1365)+486(13/10465)>18/5+3/2+3/5=57/10`.

But its required right side is

`7096981/1312311<11/2<57/10`.

For the individual lower comparisons, `380>378`, `4224>4095`, and `31590>31395`; for the upper comparison, `14193962<14435421`. Thus the obstruction is exact and requires no estimate of this partition's actual `A4` score.

This shows why merely tightening the absolute word counts cannot extend the present fixed-threshold certificate through every eighteen-class partition. A decisive next proof test is to retain the orientation signs `epsilon_u` in (2.2) for this exact partition, or change the stop-loss threshold, and prove whether the resulting signed certificate recovers `A4<=171/16`. The next universal theorem would have to handle this partition and every other `C=18` profile, followed by all levels down to ten. Correlations between row exceedances or a proved admissible reduction are additional possible mechanisms; none is supplied here.

No mathematical run is proposed for immediate execution. Any future executable test must receive its own named source, expected runtime, timeout, log/output locations under `EVIDENCE/MANY_CLASSES`, root review, and registry entry before it runs.

## 8. Self-audit and freeze scope

- The proof includes all sixteen rows and all thirty tokens and averages their actual shared-bit law.
- Class signs are independent exactly at the global-class level. The row averaging is a linear-code distribution calculation, not an independence approximation between hyperplanes or rows.
- All-separation is used precisely to prevent repeated frequencies within a class, giving nonzero within-class differences and dual minimum weight four.
- Disconnected graphs, repeated frequency-edge endpoints across different classes, absent local classes, singleton classes, and arbitrary endpoint orientations cause no omitted case.
- No assertion about sharp catalog membership is needed; the theorem applies whether a sharp restriction exists or not.
- Every spectral estimate is an upper bound obtained from the exact affine-code density. The absolute values explicitly account for unfavorable orientations.
- The combinatorial tables enumerate class-size budgets, not selected graphs. Their inequalities cover every frequency placement and every allowed graph.
- All displayed rational arithmetic was derived and checked in the proof-only argument; no script, inline mathematical execution, solver, or unregistered computation was used.
- This is at most self-audited. A fresh verifier should reconstruct the code-rank identity, the Fourier coefficient table, the universal `W4<=83` count, the rank-two identity (5.2), and the eighteen-class obstruction's enumerator and local class counts before relying on the deliverable.

End of frozen W1 v2 mathematical deliverable.
