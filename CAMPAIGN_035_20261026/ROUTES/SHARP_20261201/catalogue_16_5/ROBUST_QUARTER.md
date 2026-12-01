# Triangle repair under a controlled wrong-class mass

Let $D_i$ be three directed mixed quarters of fair input hats, let $J_i$ be three disjoint output classes, and let $j_i\in J_i$ be the three nominated hats. The actual selector may use arbitrary auxiliary information on every input. Write $\eta=\sum_i\Pr(D_i,g\notin J_i)$ and $r_i=\Pr(D_i,g\in J_i\setminus\{j_i\})$. The reference selector $g_0$ chooses $j_i$ on $D_i$, retaining the arbitrary monochromatic continuation. The reciprocal $f_0$ prescribes the matching winning head on each mixed triple of $Y_{j_i}$ and keeps the actual opponent on the monochrome. If
$$
 b=1/4-4\eta\ge0,\qquad 4r_i\le b\quad\text{for every }i,\qquad 4\sum_i r_i\le2b,
$$
then $W(f,g)\le3/8+U/16$ against every opponent $f$. This includes the balanced $1/8$ repair at $\eta=0$. It applies within a physical agreement subgroup after the ordinary label identifications.

For a proof, introduce $g'$ by replacing the wrong-class selections on $D_i$ by $j_i$, keeping everything else. Condition on the ratios of physical signs in $J_i$ to its reference sign $z_i$. The three reference signs remain independent and fair and the ratio fields are independent across the three disjoint classes. For $g'$ define $E_i\subseteq D_i$ on which its selected ratio is negative, $t_i=\Pr(E_i\mid D_i)$, $q_i=4r_i$. Then $0\le t_i\le q_i$, $\mathbb E t_i=q_i/2$, and the three $t_i$ are independent. Write $T=\sum_i t_i$. For any fixed observation $y$ and indices $k,l$, the difference between their score differences against $g$ and against $g'$ has absolute value at most $4\eta$:
$$
 \left|\mathbb E_X[(X_k-X_l)(y_{g(X)}-y_{g'(X)})]\right|
 \le4\Pr(g\ne g') .
$$
This holds before conditioning on any physical output signs and uniformly in their values. The November triangle repair gives the nominal leading head a margin of $1/2$ over other heads and $1/4$ over each outsider. Correct-class ratio changes can reduce a pairwise margin by at most $T$, as in QUARTER_REPAIR.md. A competing head cannot improve on the actual reciprocal choice since $T+4\eta\le2b+4\eta=1/2-4\eta\le1/2$.

For an outside competitor, use the same pairwise score comparison on the six mixed representative words as in QUARTER_REPAIR.md, with the margin $1/4$ reduced to $b$. The unconditional contribution of these words to the response gain over $f_0$ is at most $\mathbb E K_b(t)$, where
$$
 K_b(t)=\tfrac18\left(3(T-b)_++\sum_i(T-t_i-b)_+\right).
$$
This follows by pairing the two representative words with each winning index $i$: the unpaired free-head moment $u$ on the remaining quarter satisfies $|u|\le t_a$, and the outside moment is at most $T$. The pair of positive parts is maximized at $u=\pm t_a$, giving $(T-b)_++(T-t_a-b)_+$. The other two words are monochromatic, on which $f=f_0$.

For independent $t_i$ with the stated means, convexity separately in each coordinate bounds the expectation by $\mathbb E K_b(q_i Z_i)$ for independent fair bits $Z_i$. The expression minus $\sum q_i/16$ is convex in $q$. The polytope $0\le q_i\le b$, $\sum_iq_i\le2b$ has vertices with zero, one or two entries equal to $b$. The zero case is immediate. When one entry equals $b$ the hinge is zero. When two equal $b$ it is nonzero only with both bits active, in which case it is $b/2$. Hence the expected gain is at most $\sum_iq_i/16$ on the entire polytope.

Against the reference reciprocal response $f_0$, each of the correct-class errors picks an outsider and loses at least $1/4$; each wrong-class error loses at least $1/4$ as well. Thus $W(f_0,g_0)-W(f_0,g)\ge(\sum_i r_i+\eta)/4$. The comparison above gives $W(f,g)-W(f_0,g)\le\sum_iq_i/16=\sum_i r_i/4$. Adding and using $W(f_0,g_0)\le3/8+U/16$ proves the claim. In fact the proof leaves the additional conditional gap $\eta/4$.

The lemma gives a genuine comparison when the three selected-label tails obey their three individual quotas. A total tail bound alone does not imply those quotas. The separate diffuse-light argument already proves the $\ell=361/112$ common-triangle conclusion.
