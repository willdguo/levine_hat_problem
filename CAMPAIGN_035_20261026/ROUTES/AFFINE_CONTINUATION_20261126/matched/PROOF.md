# Exterior pairs matched at the maximum anchor

Research note, 26 November 2026. The ambient result and the physical comparison lemmas below are from the affine checkpoint on GitHub main, commit `51b697fce5d26401c8dc0ab347434a75cc94a484`. The consequences below apply in the dense finite chart of that manuscript. They have no numerical conclusion for the unrestricted game by themselves.

## 1. Paying for every matched pair

Fix a physical maximum anchor direction \(a\), output edge \(e\), and coefficient \(M\ge 3/4\). Write \(\delta=(1-M)/2\) and \(d=1-M/2\). On the quotient by \(a\), suppose the high set \(E=\{Q>d\}\) lies in the nonzero coset \(C\) of a hyperplane \(H\). Use normalized exterior measure and put \(p=\Pr_C(E)\ge1/2\). The full lift of \(C\) has nonzero normal \(n\) with \(n\cdot a=0\). The column assignment is the actual noncolliding assignment and the physical row edges are nonzero. For quotient points, \(Q\) is the unsigned pair score and \(s\le Q\) the signed pair score. Define

\[
 D=\{x\in C:\gamma(x+a)=\gamma(x)+e\},\qquad r=\Pr_C(D).
\]

The definition uses any lift of \(x\) and is independent of that choice. Since each assigned edge and \(e\) has weight two, this equality says that the two assignments have a common third hat and alternate between the endpoints of \(e\). The unmatched-pair bound gives \(E\subseteq D\). Write \(K_*=\mathbb E_Hs\), so \(K_*\le d\) and \(2S=K_*+\mathbb E_Cs\).

**Proposition.** If \(S>5/8\), then for any set \(F\subseteq D\) of relative measure \(f\ge1/2\),

\[
  \int_F Q+(1-f)\delta\le 5/8.                                          \tag{1}
\]

Here \(F\) is a set of whole quotient pairs, so its full lift is invariant under translation by \(a\). In particular,

\[
  \int_D(Q-\delta)_+\le 5/8-\delta,\qquad
  2S\le K_*+5/8+(1-r)/2 .                                                   \tag{2}
\]

**Proof.** It suffices initially to consider masks invariant under both the anchor shift and negation of the whole input stack. In fact \(F_*=\{x\in D:Q_x>\delta\}\) has both invariances: antipodal negation preserves the actual unoriented edge, every physical-edge character of the input, and therefore the raw paired score. Also \(F_*\supseteq E\). For any \(F\subseteq D\), its paid value is \(\delta+\int_F(Q-\delta)\), which is at most the paid value on \(F_*\). Hence proving the uniform paid cap for doubly invariant masks proves (1) for every stated mask. All uses of the density-dependent homogeneous refinement below concern a doubly invariant mask. Write \(g(y)\) for the physical row edge and
\(G=\{y:g(y)\cdot a=y\cdot e\}\). The anchor gives \(\Pr(G^c)=\delta\).
For \(x\in F\), averaging the two raw lift contributions gives

\[
 Q_x=\mathbb E_y 1_G(-1)^{x\cdot g(y)+y\cdot\gamma(x)}.
\]

Thus an input outside \(G\) contributes zero to the raw integral. Pay it \(1-f\) instead. This increases the total by exactly \((1-f)\delta\). Pair inputs \(y,y+e\). On \(F\), each column crosses \(e\), so the two column characters are negatives. Two rejected inputs have paid orbit mean \(1-f\le1/2\). With one agreeing input, the paid mean is at most \((f+1-f)/2\). For two agreeing inputs the orbit mean is at most \(1/2\) unless \(g(y)+g(y+e)=n\). Indeed, the two contributions cancel wherever \((g(y)+g(y+e))\cdot x=0\). A nonconstant character on the exterior is negative on exactly half of it, and the trivial character is never negative. The exceptional case must have \(|n|=2\) or \(4\).

For completeness, the domain checks for the three exceptional comparisons follow. Each comparison is used in its proof form on the indicated subset; this matters because the advertised statements often abbreviate that subset to the numerical highs.

* **Four equal anchor bits, \(|n|=4\).** The four minority classes are fixed by \(a\). On \(F\) the assigned third label is unchanged and the chosen endpoint is switched by \(a\). In the paid homogeneous four-hat calculation, take \(A_{jl}\) to be the mass of \(F\) with third label \(l\) in class \(j\). Their row sums are at most one and their average is \(f\). These are precisely the conditions on the arrays in the proof of the homogeneous four-hat lemma. In its subtraction of the constant-pattern hinge, each paid rejected row still obeys the required pointwise bound \(1-|Z_0|\), since \(|Z_0|\le f\). The opposite-endpoint half has no exceptional agreeing rows. The comparison therefore bounds the *paid* quantity by \(\min\{9/16,3/8+f/4\}\le5/8\), including \(f=1/2\) and \(f=1\).

* **Two anchor bits of each value, \(|n|=4\).** The alternative anchor patterns are exhausted because \(n\cdot a=0\). Apply the equal-endpoint and odd-endpoint comparisons of the paid mixed four-hat proof to the arrays of \(F\). They use only genuine matching and shift invariance in forming the endpoint and third-hat signs. If \(c\) is the exterior mass in \(F\) carried by its two most popular third hats, the even-endpoint paid integral is at most \(1/4\), and the total paid upper bound is \(\max\{5/8,1/4+c/2\}\). This proves (1) for \(c\le3/4\). When \(c>3/4\), use the four phases after conditioning on ratios within the two singleton buckets and the remaining bucket. If the sum \(Z\) of the four best signed affine overlaps on \(F\) exceeds three, the product test in the mixed four-hat theorem constructs a true physical affine column prescription agreeing on more than \(3/4\) of the entire exterior. Every point outside \(F\) is counted as an error in this argument. The fourth symbol is unused, and the mass outside the two singleton buckets is at most \(1-c<1/4\). These facts exclude the rank-two and third-bucket alternatives exactly as in the theorem. General affine reciprocity applies since \(n\) is nonphysical and \(K_*\le d\le5/8\). It would give \(S\le5/8\). Thus \(Z\le3\). For the conditional odd-phase rejection mass \(D_1\), the paid-comparison calculation bounds the unadjusted odd contribution by \(3/8-D_1(3-2f)/4\). Since \((3-2f)/4\ge1-f\), adding the rejection payment preserves the odd upper bound \(3/8\). This proves (1). A missing second third hat can be supplied as an unused hat, as in the theorem.

* **Physical normal, \(|n|=2\).** Normalize the exterior by setting its two normal-hat signs to \(+1,-1\), and denote the remaining relative input signs by \(Z\). This uses the antipodal invariance of the physical edges and of \(F\). On \(F\) the assigned literal is the product of its endpoint sign and its third-hat sign, represented by \(f_{J,Y}(Z)\) in the sharp weight-two proof. The two targets in a \(y,y+e\) orbit are negatives. For two agreeing rows whose restricted frequencies differ, their paid mean is at most \(1/2\), as above. Opposite representatives of one restricted frequency must be the two edges joining a common hat to the two normal hats. Their absolute correlation with the masked target is bounded by its largest singleton coefficient. Consequently the paid total is at most
  \[
    1/2+\mathbb E_{J,Y}
       \left(\max_b\left|\mathbb E_Z1_F f_{J,Y}(Z)Z_b\right|-1/2\right)_+ .
  \]
  The single-rejection and double-rejection orbits obey the baseline individually. Complete the mask to endpoint-plus-third literals by giving each missing normalized input its own unused third hat, padding the ignored input coordinates first if needed so every added label has exterior mass strictly below \(1/4\). Conditional averaging over those fresh signs restores the masked coefficients, so convexity can only increase the hinge. A filled hinge greater than \(1/8\) invokes the derivative and affine-recovery argument of the sharp weight-two theorem, producing one of the six prescriptions with agreement strictly above \(3/4\). This argument starts with a *hinge* above \(1/8\); it does not require that the unpaid integral on \(F\) exceed \(5/8\). A predicted third hat occurs on at least half the cube, so agreement above \(3/4\) rules out any predicted fresh label. The same prescription therefore agrees with the actual columns on more than \(3/4\) of \(C\). The six physical comparisons give \(S\le5/8\) or \(\mathbb E_C Q\le5/8\). The latter also gives \(S\le5/8\) because \(K_*\le d\le5/8\). This contradicts the premise, proving (1).

If \(|n|\) is neither two nor four, all orbits obey the \(1/2\) upper bound without the score premise. Finally, \(F=\{x\in D:Q_x>\delta\}\) contains all of \(E\), so it has admissible density. This choice gives the first inequality of (2). For the second, take \(F=D\). Off \(D\) the signed score is at most \(d\), and \(d-\delta=1/2\). This proves (2).

In particular, when \(S>t\ge5/8\), the matched density satisfies
\[
 r < 17/4-M-4t-2(d-K_*).
                                                                            \tag{3}
\]
For the homogeneous four-hat case replace \(17/4\) by \(33/8\); for normals of other weights except two and four replace it by \(4\). The strict inequality at the hypothesized score turns into a closed upper bound in rectangle calculations. The assumption \(S>5/8\) in (1) is essential to this argument for the mixed and physical cases. The target \(V_2=7/20\) corresponds to \(S=3/5\).

## Sources on main

All chapter names refer to `research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/latex/`.

* `two-sided-parity.tex`, formula after the definition of the anchor agreement set, supplies the unmatched-pair ceiling and matched-pair formula.
* `r29-small-exterior-normal.tex` and `r31-homogeneous-four-hats.tex`, especially the paragraph on rejection loss, give the nonexceptional and homogeneous paid orbit comparisons.
* `r31-mixed-four-hats.tex`, Theorem `thm:r31-mixed-four-hats`, its invariant-subset paragraph, `cor:r31-general-affine-reciprocity`, and its final paid calculation give the two-against-two case.
* `r32-weight-two-cubes.tex`, Lemma `lem:r32-dimensional-hinge` and the recovery proof of `thm:r32-sharp-weight-two`, together with the six physical comparisons in `r31-star-palette.tex`, give the physical-normal case. The payment itself is spelled out in `r32-unrestricted.tex`, equation `eq:r34-paid-high`.
