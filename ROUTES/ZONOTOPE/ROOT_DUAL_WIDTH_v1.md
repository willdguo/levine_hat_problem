# Dual finite-cube formulation — root v1

Status: candidate. Root exploratory contribution, no independent-wave credit and not an authorized live W2 input. Dependencies: only S-0001 and elementary finite maximization; no other live-family claim is used. This does not resolve the target.

For m>=2 let M_m be the maximum A_4 over all-separated partitions into at most m classes, permitting unused labels among 1,...,m. Unused labels receive independent signs but do not affect the score, so they do not change this maximum. For a map f:{-1,1}^m -> F_2^4 define

    t_(a,c)(f)=2^(-m) sum_e e_c (-1)^(a dot f(e)).

Then the exact finite dual identity is

    4(M_m-15/2) = max_f sum_(a!=0)
                       [max_c t_(a,c)(f)-min_c t_(a,c)(f)].

Proof: For every endpoint assignment choose its distinct endpoint classes u_a,v_a and define q_c=sum_a(1_(u_a=c)-1_(v_a=c))chi_a. Expanding the S-0001 score and averaging the row-independent scalar term gives A_4=15/2+(1/4)E max_x sum_c e_c q_c(x). The law of all signs is symmetric, so either sign of the character term gives this same expectation. For a fixed assignment the maximum can be chosen separately for each sign state; hence its expected maximum equals max_f sum_a(t_(a,u_a)-t_(a,v_a)). All sets are finite, so maximizing next over endpoint assignments commutes with max_f. Each frequency may choose its endpoints independently. Its best difference is max_c t-min_c t. If this spread is positive, its extremizing labels are distinct. If zero, any two distinct labels achieve it; m>=2 ensures their existence. Removing unused class labels yields a valid all-separated partition into at most m nonempty classes. This proves both directions of the identity.

The universal all-separated target is equivalent to bounding the displayed objective by 51/4 for m=30. The identity does not preserve the none-sharp restriction when optimizing endpoints independently. Thus it is a sufficient stronger formulation for the campaign, not a solution of the remaining case. No first-level Fourier or partition theorem giving the required bound is presently supplied.

Remaining gap: establish a dimension-uniform bound on the sum of coordinate spreads of these fifteen jointly multiplicative Boolean characters. Bounding their individual first-level energies discards their common four-bit output map and is insufficient on its own. Next decisive test: obtain a sharp inequality using that multiplicative compatibility, or exhibit a concrete map whose objective exceeds 51/4 and reconstruct its full partition/hypotheses before treating it as evidence against the target. No computational run is proposed here.
