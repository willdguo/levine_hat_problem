# CODING W1R2 working notes — v1

Status: **candidate, incomplete**. This is a saved starting draft after the interrupted assignment resumed; no theorem resolution or independent review is claimed.

Exact target remains S-0001: every all-separated, none-sharp dimension-four partition has expected decoding defect at least 9/16, equivalently A_4 at most 171/16. KD-0001 is candidate material only; relevant identities will be proved again if used in the deliverable.

Bounded objective: prove an orientation-sensitive circuit-packing inequality with an exact shared-class-bit probability formula. A circuit is a minimal nonempty zero-sum set of distinct nonzero frequencies. An active circuit with odd desired-bit syndrome must contain a decoding error. The class multigraph carried by that circuit determines whether simultaneous activation is possible and whether its odd syndrome is forced or equiprobable. This is a proposed proof route, not yet a saved proved claim.

No computation has been performed or authorized. No off-route reads occurred. Full initial input manifest is `INPUT_MANIFEST_W1R2_v1.md`.

## First saved proved piece — candidate

For any frequency circuit Q, form its class multigraph G_Q with the same edges. Write v_Q for its incident-vertex count and k_Q for its component count. If G_Q is not bipartite, all its edges cannot be active simultaneously. If it is bipartite, choose in each component a coloring h with h_u+h_v=1 on edges. Every active state has e_v=t_j+h_v in component j, with independent fair t_j conditional on activation. The activation probability is 2^(k_Q-v_Q). The desired syndrome is sum_(a in Q)e_(u_a)=sum_j (m_j mod 2)t_j+eta, where eta=sum_(a in Q)h_(u_a) mod 2 and m_j is the component edge count. Therefore the probability p_Q of an active odd-syndrome circuit is 0 for a nonbipartite graph; it is 2^(k_Q-v_Q-1) if some m_j is odd; otherwise it is eta*2^(k_Q-v_Q). In the last case eta is independent of the chosen component colorings because every m_j is even.

If deterministic nonnegative circuit weights w_Q obey sum_(Q containing a)w_Q<=1 for each frequency a, each decoder's error set hits every active odd-syndrome circuit. Summing these hit inequalities gives delta(e)>=sum_Q w_Q 1_(Q bad at e); expectation gives E delta>=sum_Q w_Q p_Q. Shared class bits are retained by the graph probability formula and no circuit independence is assumed.

These derivations are candidate paper proofs and will be expanded in the immutable deliverable. They have not been independently audited.

## Saved obstruction construction to be fully proved

Take six class vertices with labels 0,e_1,e_2,e_3,e_4,e_1+e_2+e_3+e_4. Label the fifteen edges of K_6 by their endpoint sums, which give each nonzero vector exactly once. Orient every edge from its smaller indexed class to its larger indexed class; assign its 0-token to the former and 1-token to the latter. Every hyperplane restriction is K_4 disjoint union K_2, so it has six surviving classes and is not the connected six-class T4 catalog graph. A frequency circuit carried by a class cycle must be that entire cycle; otherwise its class graph is a forest. The only active class cycle among circuit sizes 3,4,5 is a four-cycle. This implies p_Q<=|Q|/32 for every circuit, hence every deterministic weighted circuit certificate is at most 15/32, below the required 9/16. This is a proposed auxiliary-certificate obstruction, not a target counterexample.
