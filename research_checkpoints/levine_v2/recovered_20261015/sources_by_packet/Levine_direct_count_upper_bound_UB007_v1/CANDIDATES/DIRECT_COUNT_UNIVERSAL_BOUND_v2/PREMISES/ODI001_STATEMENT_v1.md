# Odd-subspace incidence: theorem-only contract v1

## Definitions and domain

Let d be any integer with d>=3, V=F_2^d, and A any subset of V minus {0}. An odd relation means a subset of distinct vectors of odd cardinality whose sum in V is zero. Let N(A) be the number of three-dimensional linear subspaces U<=V such that A intersect U contains an odd relation.

A binary line is the three nonzero vectors of a two-dimensional linear subspace. For every hyperplane H<=V set D=A intersect H, j=|D|, and let L(D) be the number of binary lines contained in D. Put

s=2^(d-3), r=2^(d-2)-1, k=2^(d-1)-1,
T=(2^d-1)(2^d-2)(2^d-4)/168.

For nonnegative integers j define lambda(0)=0. For j>=1 define lambda(j)=floor(j(j-1)/6)-epsilon(j), where epsilon(j)=1 exactly when 6 divides j(j-1) and j+1 is not a power of two, and epsilon(j)=0 otherwise. For 0<=j<=k put

B_d(j)=min{T, srj-s binom(j,2)+(2s-1)lambda(j)}.

Define tau(A) as the minimum of |A intersect ker(f)| over all nonzero linear functionals f:V->F_2.

## Deterministic conclusions

The number of three-dimensional subspaces of V is T. For every A and every hyperplane H, with no minimizing requirement, 0<=j<=k and

N(A)<=srj-s binom(j,2)+(2s-1)L(D),
L(D)<=lambda(j)<=floor(j(j-1)/6),
N(A)<=B_d(j),
N(A)<=srj-((s+1)/3)binom(j,2)<=srj.

The boundary values of lambda are lambda(0)=lambda(1)=lambda(2)=0, lambda(3)=1, lambda(4)=1, and lambda(9)=11; the domain of a particular hyperplane size remains 0<=j<=k.

The quantity tau(A) equals the minimum over all hyperplanes H and equals the minimum over nonzero coordinate vectors t in F_2^d of |A intersect {x:sum_i t_i x_i=0}|. It satisfies 0<=tau(A)<=k, N(A)<=B_d(tau(A)), and N(A)<=sr tau(A). Moreover tau(A)=0 if and only if A has no odd relation.

## Arbitrary-law conclusion

Let A be a random subset of V minus {0} with any probability law, and let p in [0,1]. Suppose for every three-dimensional U<=V the probability that A intersect U contains an odd relation is at least p, evaluated under this same law. Then

E[tau(A)]>=p(2^d-1)(2^(d-1)-1)/(21*2^(d-3)).

In particular the conclusion is E[tau]>=p at d=3 and E[tau]>=5p/2 at d=4. No independence, symmetry, graph realization, or other support assumption is imposed. There is no conclusion concerning any graph quantity or game value.
