# Three triangle targets with unrestricted minority lookahead

Suppose each player has three possible triangle targets. The triangles' four states on each stack are independent uniform states, zero when monochromatic and otherwise specifying the minority vertex. This includes triangles in a physical cactus, including shared articulation vertices, by the independent relative-coordinate representation. Each player chooses which of the three triangles to target using the flags of the observed triangles, and may use arbitrary independent private information. Within their target they may choose any of its three edge marks using the entire observed stack, including **all three minorities**. Then the unsigned probability of two active edges is at most \(819/2048\), and this is sharp. The opposing lists of triangles may be different. In particular if both players use the first nonempty group of three triangle flags, with such within-group target choice and unrestricted within-triangle choice, their original win probability is at most \(7/20\). Equality is attained by the usual cyclic scanner.

**A finite upper functional for any number of targets.** Write \(T\) for the observed \(Y\)-flags and \(S\) for the observed \(X\)-flags. The target choices are \(i=I(T)\) for Alice and \(j=J(S)\) for Bob. Each flag is active with probability \(3/4\), independently. Other data on the two sides may be fixed before the comparison provided the flags retain their product law and, given the flags, the mixed minority positions on each side remain independent uniform. The only restriction is on the target index; identifying the *excluded* minority position of the chosen mark may use arbitrary lookahead.

Given \(T\), let \(l\in\{1,2,3\}\) be the minority index that makes Alice's chosen mark zero on a mixed target, and write \(p_l=\Pr(l\mid T)\). For an active observed triangle \(j\) with minority \(y_j\), put
\[
 C^T_j(l,k)=\Pr(l,y_j=k\mid T)-p_l/3.
\]
Let \(D^S_i\) be the corresponding matrix for Bob's omitted index and \(x_i\). Given \(S,T\) with both targets active, the win probability from the marks is
\[
 1-2/3+\Pr(l=x_i,\ b=y_j\mid S,T)
 =4/9+\langle C^T_j,(D^S_i)^\top\rangle_{\rm F}.
\]
Indeed the stacks remain conditionally independent, and the centered matrices have both row and column sums zero. If either target is inactive, unsigned payoff is zero. For fixed \(l,T\), projection of its centered indicator on the centered functions of \(y_j\) has squared norm \(3\sum_k C^T_j(l,k)^2\). Different active triangles give orthogonal subspaces. Summing Bessel's inequality over \(l\) therefore gives \(\sum_j\|C^T_j\|_{\rm F}^2\le(1-\sum_lp_l^2)/3\le2/9\), setting the inactive terms to zero. Put \(u_j=\|C_j^T\|_{\rm F}/\sqrt{2/9}\) and similarly \(v_i=\|D_i^S\|_{\rm F}/\sqrt{2/9}\).

Write \(P_{ij}=\Pr(I=i,T_j=1)\), \(Q_{ji}=\Pr(J=j,S_i=1)\), and \(V=\sum_{ij}P_{ij}Q_{ji}\). For \(U_{ij}=\mathbb E[1_{I=i}u_j]\), \(V_{ji}'=\mathbb E[1_{J=j}v_i]\), Cauchy–Schwarz followed by the arithmetic–geometric mean gives
\[
 2U_{ij}V'_{ji}\le Q_{ji}\mathbb E[1_{I=i}u_j^2]
                       +P_{ij}\mathbb E[1_{J=j}v_i^2].
\]
The zero-support cases follow directly. Since the squared controls sum to at most one and vanish off active flags, the unconditional unsigned win probability \(W\) satisfies
\[
 \frac94 W\le V+\frac14\left(
 \mathbb E_T\max_{j:T_j=1}Q_{j,I(T)}
 +\mathbb E_S\max_{i:S_i=1}P_{i,J(S)}\right),
\]
where an empty maximum is zero.

**Exact check at three labels.** A flag word \(T\) has integer weight \(3^{|T|}\) out of 64. The target on the zero word does not affect any term. Enumerate its three choices independently on each of the seven other words, on each side. For every one of the \(2187^2=4,782,969\) table pairs, [the C++17 integer verifier](three_policies.cpp) computes four times the sum of the products of the two unnormalized mass tables and adds the two unnormalized maximum sums in the display. The largest result is 14,742 out of 16,384, reached by 36 table pairs. Thus \(W\le(4/9)(14742/16384)=819/2048\).

Order three pairwise corresponding indices and name the first locally active one. If both stops coincide and their two minorities differ, both players can ensure active marks by excluding the observed minority with the same correspondence. This gives \((2/3)(3/4)^2(1+1/16+1/256)=819/2048\). The \((3!)^2=36\) independent choices of the two corresponding orders give distinct target-table pairs, so the maximizing target policies are precisely the common paired priorities, ignoring the zero-word choice. The automatic zero-word claim uses the fact that the opposing target must also come from these three triangles.

**Infinite sequence of groups.** Require both players' targets to lie in the group with the first locally observed active flag. Conditional on both players reaching a group, the two local three-flag words have their original independent laws. The within-group target can depend on the three flags and other independent states; condition on such external data, separately on each stack. The within-target mark choice may always use all local minorities. If the stop indices differ, the earlier choice hits an all-zero group on its own stack, so the unsigned payoff vanishes. Complete the within-group actions on a zero flag word by any target in that group. The completed comparison has zero activity whenever either current word is zero and agrees with the two current stops otherwise. The chance the two stacks advance jointly past a group is \(1/4096\). Summing the preceding upper bound over common stops gives \(W\le(819/2048)/(1-1/4096)=2/5\). Countable summation is justified by disjoint stop events and bounded payoffs. Physical orientations obey \(4P-1\le W\), and disjoint three-hat cycles in the usual infinite priority order attain equality.
