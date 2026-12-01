# Two minority controls on one side

In the cactus class of ONE_CONTROL_CACTUS.md, suppose Alice has one
minority control and Bob has **up to two**, named from his flags and
admissible metadata. Bob's unordered edge may depend jointly and
arbitrarily on the two selected minority symbols. His output triangle
is still chosen from flags and metadata. The roles may be exchanged.
Then \(P\le7/20\), attained by the original cyclic priority strategy.
The proof also gives a weighted condition allowing any number of controls.

Identify the three possible edges in each mixed target by their omitted
vertex, labeled \(1,2,3\). An edge cuts precisely if its omission differs
from the target minority. For bounding the absolute product we may fill
a zero difference by any physical edge compatible with the control
information. As in the one-control proof, legalize a missing or inactive
control on Alice's side by naming an available control; on such inputs
the unordered choice can ignore the newly named minority. On Bob's side
remove inactive controls. Finite flag collections may be padded as in the
availability lemma.

Fix Bob's flags, admissible metadata, target \(j\), and list \(L\) of
distinct active controls. Conditional on these data the \(X\) minorities
\(U_i\), \(i\in L\), are independent uniform ternary variables. The
two stacks' variables remain independent. When both targets are mixed,
the baseline upper bound \(4/9\) applies outside the cases where Alice
names \((i,j)\) with \(i\in L\). Indeed if her target is outside \(L\)
its minority is independent of Bob's entire edge choice, and if she
controls a label other than \(j\), the reverse order of integration
gives the same conclusion. An inactive target contributes zero.

For \(i\in L\) let \(w_i\) be Alice's probability of naming \((i,j)\).
Her legal control makes \(T_j=1\) on that event. These weights are
known from the strategy law and Bob's fixed target and list; their use
does not reveal Alice's flags to Bob. Ignore indices of zero weight.
Conditioned on this name and her flag/metadata choices, Alice omits a
vertex \(r_i(V)\), where the minority \(V\) in \(Y_j\) is uniform.
Equivalently, after averaging her private data, use a random map
\(r_i:\{1,2,3\}\to\{1,2,3\}\), independent of \(V\) and the \(U\)'s.
Only its marginal output law at each of the three symbols is needed.
Bob omits a vertex \(B(U)\). For the event carrying weight \(w_i\),
inclusion--exclusion gives
\[
\Pr(\text{both cut})
  =\tfrac13+\Pr\big(U_i=r_i(V),\;V=B(U)\big).
\]
Both individual equalities have probability \(1/3\), by independence
between stacks.

Let \(W=\sum_i w_i\). Integrating over \(V\) last, and allowing a
maximizing choice for Bob's omission, bounds the weighted total by
\[
 \frac W3+\frac13\,
 \mathbb E\max_{k=1,2,3}\sum_iw_i\,1_{\{r_i(k)=U_i\}}.                 \tag{1}
\]
For stochastic maps one can grant Bob their sampled values to obtain
this upper bound and then apply a uniform deterministic-map inequality.

For two controls of weights \(w\ge v\), write the sum inside the
maximum as a first vote of weight \(w-v\) plus two votes of weight
\(v\). The first part contributes at most \(w-v\). For the equal-weight
pair, both unit votes can fit a single value of \(k\) only if
\((U_1,U_2)\) belongs to the list of at most three pairs
\((r_1(k),r_2(k))\). This has probability at most \(1/3\). The
expected maximum count is at most \(1+1/3\). Therefore (1) is at most
\[
 \frac W3+\frac{w+v/3}{3}=\frac{4W}{9}+\frac{2w}{9}.
\]
This also holds for a single control by taking \(v=0\). In the
auxiliary rendezvous game, let Bob name his original target \(j\)
with the active control \(i\) of maximum weight. If the list is empty
or all its weights vanish, use any available control. This is a local
measurable decision, breaking ties by a fixed order. Its conditional
agreement probability is at least \(w\). Together with the preceding
baseline cases, the conditional absolute product is bounded by \(4/9\)
times this auxiliary availability payoff with agreement bonus \(1/2\).
Average over Bob's data and apply the sharp \(9/10\) rendezvous bound
to obtain \(u=\mathbb E AB\le2/5\).

## The precise multiple-control cost

For arbitrary finite weights the largest possible expectation of the
maximum in (1), over all omission maps, equals
\[
 \mathbb E\max_{k=1,2,3}\sum_i w_i1_{\{\eta_i=k\}},
 \qquad \eta_i\text{ independent uniform ternary.}
\]
Indeed condition on all but the vote of one index. If the other
candidate scores are \(z_1,z_2,z_3\) and \(M=\max_k z_k\), the
increment from boosting a group of candidates is the maximum of
\((z_k+w_i-M)_+\) over that group, with zero for an empty group.
Averaging over the three equally likely \(U_i\), separating each
candidate into its own group can only increase this sum of maxima.
Replace each omission map by a permutation in turn. Its vote then
goes to a single uniform candidate and the index votes are independent.
Identity maps attain the formula. Summable countable lists follow by
truncating the weights, since the omitted mass bounds the change in
the maximum.

In particular a list of any size still satisfies the two-control
conclusion if, for every Bob data choice, its heaviest \(w_1\)
is at least the sum of the remaining weights. Split off
\(w_1-\sum_{i>1}w_i\) for the first vote and apply the equal-pair
argument to vote 1 and vote \(i\) with weight \(w_i\). This proves
that the expectation in (1) is at most
\(w_1+\sum_{i>1}w_i/3\).

For three weights \(w_1\ge w_2\ge w_3\), the exact expectation of
the maximum is
\[
 w_1+(w_2+w_3)/3+(2/9)(w_2+w_3-w_1)_+ .
\]
To verify it, partition the ternary votes into all equal (probability
\(1/9\)), all different (\(2/9\)), and each of the three choices of
the equal pair (\(2/9\) each). Thus the additional term beyond the
single-name comparison in the absolute-product bound (1) is exactly
\((2/27)(w_2+w_3-w_1)_+\) in the worst case. For three equal
positive weights it is nonzero, using identity omission maps and
plurality as Bob's omission. This obstructs the local comparison;
it establishes neither a global availability violation nor a strategy
above \(7/20\).
