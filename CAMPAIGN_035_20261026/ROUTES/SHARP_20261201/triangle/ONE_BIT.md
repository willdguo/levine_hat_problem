# Physical triangle repair with word-specific labels and one outside input

Use the notation of the November 28 manuscript at main `5e7b1d9b`. Let \(U=4V_2-1\), \(w=\mathbb E_Y R_g(Y)\), and \(B_0=3/8+U/16\). The recursive three-hat rule gives \(U\ge2/5\), hence \(B_0\ge2/5\). In what follows all hats mentioned are physical coordinates. Choose three distinct input hats, number them cyclically, and put \(D_a=\{x_a=+1,x_{a+1}=-1\}\). Their union is the mixed event. Let \(M_X\) denote its complement.

**Theorem.** Suppose on each \(D_a\), \(g\) chooses a label in \(J_a\), where the three output classes are disjoint. On this event the choice may depend on the free head sign \(x_{a+2}\) and on one additional fixed physical input sign \(u\) common to the three classes. The rule on \(M_X\) is arbitrary and the opponent is unrestricted. Then \(w\le B_0\). If at least one quarter uses two distinct labels, then \(w\le B_0-1/320\).

Let an unrestricted rule agree with such a rule except on a subset of the mixed inputs of total mass \(\epsilon\); use its own monochrome rule as the template's continuation. If \(\epsilon\le1/320\), its value still satisfies \(w\le B_0\). In the case of one label per class the ordinary physical triangle repair applies directly for \(\epsilon\le1/16\). If the unrestricted game had \(U>2/5\), then \(B_0<U\), so the neighborhood is excluded from an optimizing sequence with correlations tending to \(U\).

## Sign agreement and the six-word case

Let \(n\) be the number of labels the mixed rule actually uses. Their signs agree within each class on an event \(H\) of probability \(2^{3-n}\). Conditioning on \(H\) leaves three independent class representatives and all signs outside those \(n\) labels independent. Identifying equal signs is a physical compression. The mixed rule is now reciprocal to a three-hat rule. The physical three-hat calculation gives
\[
   \mathbb E[R_g\mid H]=3/8+w'/16\le B_0.
\]
In fact, on mixed output heads the reciprocal best head beats every outsider even with an arbitrary monochrome continuation, since its mixed-score gap to an outsider is \(1/2\) and the monochrome correction to the gap is at most \(1/4\). On monochrome output heads all input-mixed contributions vanish. The last residual \(w'\) belongs to the compressed ordinary game conditioned also on both heads being monochrome. This includes \(n=3\), where \(H\) has probability one.

For a direct special case, suppose the mixed rule is independent of \(u\), so there is one label per mixed head word. On each class where its two labels disagree, the selected sign has the form \(z_a x_{a+2}\). On all other classes it is \(z_a\). Conditional on the agreement pattern, the \(z_a\) are independent fair signs. The mixed contribution at every outsider is zero. If \(m(y)=\mathbb E[1_{M_X}x_0 y_{g(X)}]\), the mono contribution at each head is \(m(y)\); at any outsider its difference from \(m(y)\) is at most \(1/4\). The common shift has zero mean on the conditioning event by sign reversal. Enumerating the eight \(z\)'s and the six head words in units of \(1/8\) gives the sums of the maxima of the three head entries and the constant two as \(20,24,16\) when respectively one, two, or three classes disagree. Thus \(\mathbb E[R_g\mid\text{pattern}]\le5/16,3/8,1/4\) respectively. One may use the maximum score in place of the half-range because all the conditioning events are invariant under global output-sign reversal.

## One additional physical hat

Each class can use one to four labels on its four equally likely combinations \((x_{a+2},u)\). Its relevant data consist of the partition of these four states by equality of the chosen labels. Number labels in order of first occurrence. Restricted-growth strings enumerate the fifteen partitions exactly. Labels of different classes are distinct. For a given output word \(y\), let \(h_0,h_1,h_2,h_u\) be the mixed-input scores at the respective coordinates, expressed in units of \(1/16\). On each of the twelve states add its three head signs and its \(u\) sign to their respective entries, multiplied by the selected \(y\) sign. Every other physical coordinate has zero mixed score, by independence. Its monochrome score differs from \(m(y)\) by at most \(1/4\), using \(\mathbb E[1_{M_X}|X_i-x_0|]=1/4\).

The difference between the monochrome score for \(u\) and \(m(y)\) is \((\rho_+(y)-\rho_-(y))/8\), where \(\rho_\pm(y)\) is a convex combination of the physical output signs. Explicitly the two input events \((M_X,u,x_0)=(1,+1,-1),(1,-1,+1)\) have probability \(1/16\) each, and the distributions of \(g\)'s outputs on those events give the two combinations. Sampling one label \(b,c\) respectively from these distributions and using convexity bounds the expected maximum on \(H^c\) by the average, over \((b,c)\), of
\[
 \frac1{16}\mathbb E_{y\mid H^c}
 \max\{h_0,h_1,h_2,4,h_u+2(y_b-y_c)\}. \tag{1}
\]
The pair \((b,c)\) is chosen independently of \(y\). It is enough to enumerate the \(n\) mixed labels plus two fresh physical labels, allowing equality. Formula (1) handles arbitrary use of all other input and output hats on the monochrome branch.

The following table gives the maximum numerator from (1) at each \(n\), over all partitions except the three exceptions treated below, and over the label pair. The denominator is \(64(2^n-8)\), accounting for four assignments of the fresh signs.
\[
\begin{array}{c|rrrrrrrrr}
 n&4&5&6&7&8&9&10&11&12\\\hline
 \#\text{ partitions before removing exceptions}
 &21&165&598&1032&939&471&129&18&1\\
 \text{maximum numerator}&200&608&1376&2928&5840&11648&23072&44208&84864
\end{array}
\]
The self-contained integer checker in `one_bit.cpp` evaluates this expression directly. Within each class use state order \((-,-),(-,+),(+,-),(+,+)\). Build each restricted-growth word from a leading zero and the successive choices between zero and one greater than the largest entry seen. Enumerate the three class partitions and the \(2^n-8\) words in \(H^c\). Compute the four mixed scores, sum (1) over the four outside signs and maximize over ordered \((b,c)\). The checker asserts the displayed counts and numerators. Writing \(K_n\) for the table's rational upper, each row gives \((1-2^{3-n})(2/5-K_n)\ge1/320\). Combining with the conditional Bellman upper on \(H\) proves \(w\le B_0-1/320\) for the listed cases.

## The three exceptional partitions

In the exceptions two classes use one label and the third selects between two labels according to \(u\). There are four mixed labels altogether, and \(\Pr(H)=1/2\). Let \(\delta=\Pr(g(X)\text{ is outside these four labels}\mid M_X, u\ne x_0)\). The expected number of outside choices among the sampled \((b,c)\) is \(2\delta\). For zero, one and two outside choices, (1) has respective maxima \(208/512,184/512,172/512\). The checker also asserts these three small sums. Thus
\[
 \mathbb E[R_g\mid H^c]\le13/32-9\delta/128.
\]
On \(H\) the three compressed output heads are equal in the residual game, so all original four mixed labels have one sign in that game. Replace the selector there by this common label on \(u\ne x_0\). For each changed output the two signs differ in mean absolute value one, since the outside hat and the common hat are independent. The loss in residual best-response correlation is therefore at most \(\delta/2\). The altered branch on \(u\ne x_0\) contributes zero to every coordinate score by antipodal reversal. On \(u=x_0\) identifying these input hats gives another ordinary game. Consequently \(w'\le U/2+\delta/2\). Averaging the two output conditions yields
\[
 w\le25/64+U/64-5\delta/256\le B_0-1/320,
\]
where the last inequality uses \(U\ge2/5\).

Changing the mixed selector on total input mass \(\epsilon\) changes its unrestricted best-response value by at most \(\epsilon\), since for each changed input the old and new distinct output hats have expected absolute sign difference one. This proves the stated robustness for split classes.

## Scope in first moments

The output classes need only be prescribed for the comparison template. A further extension allows genuine dependence on arbitrary outside inputs whenever its conditional first moments are represented by a mixture of the templates. More precisely, on each mixed head word require the same label probabilities and first moments \(\mathbb E[X_i1_{g=j}\mid X_{\rm head}=x]\) for all outside \(i\) and all mixed labels \(j\) as an average of one-bit rules using disjoint prescribed classes. The mixing distribution is shared across the six words, and its common physical outside index may also be randomized. Leave the original monochrome continuation intact in every term. The resulting full score vector for every \(y\) is the average of the template vectors. Convexity of the half-range gives the Bellman upper. For example, if all mixed choices are invariant under simultaneous negation of the outside signs at fixed head, their first moments in every outside coordinate vanish. Sample a head-only template independently from the output distribution of each of the six head words. Exact class support then gives this representation, irrespective of how many labels occur.

The upper-tail data of the pinned physical extension imply agreement with an output class on most mixed inputs. They provide no established one-bit representation of its within-class choices. The restricted theorem and its moment criterion do not establish the unrestricted value.
