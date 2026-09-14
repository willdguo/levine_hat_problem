# FIRST_LEVEL preparatory kill working draft — v1

Inputs and restrictions are recorded in KILL_INPUT_MANIFEST_v1.md. This early draft is not a promoted result.

Let epsilon_c=2 e_c-1, chi_a(x)=(-1)^(a dot x), and p_b(a)=c_pi(a,b). For d=4,

    sum_(a,b) e_(p_b(a)) L_(a,b)(x)
      = 15/2 + (1/4) sum_c n_c epsilon_c
        + (1/4) sum_(a != 0) (epsilon_(p_1(a))-epsilon_(p_0(a))) chi_a(x),

where n_c is the number of tokens in class c. The middle term has mean zero and is independent of x. Consequently

    A_4(pi)=15/2+(1/4) E max_x sum_(a != 0)
                       (epsilon_(p_1(a))-epsilon_(p_0(a))) chi_a(x).

For every map f:{-1,1}^C -> F_2^4 define beta_(a,c)=E epsilon_c chi_a(f(epsilon)). Finite pointwise maximization gives the exact candidate formulation

    A_4(pi)=15/2+(1/4) max_f sum_(a != 0)
                     (beta_(a,p_1(a))-beta_(a,p_0(a))).

Main adversarial checks planned: smallest class counts, character product-law compatibility, the effects of deleting unused endpoint labels, the difference between unrestricted all-separated optimization and the none-sharp subcase, and the exact target normalization 4(171/16-15/2)=51/4.

Checks completed by direct proof, without executable mathematical computation:

- One input sign gives a half-difference of two character codewords, hence either zero or exactly eight nonzero coefficients in dimension four.
- For two input signs, beta_1+beta_2 and beta_1-beta_2 independently are half-differences of two character codewords. This is a complete deterministic coefficient characterization at C=2.
- Every two-class separated partition has A_4<=19/2 and every rank-three restriction has A_3<=9/2, hence all those restrictions are nonsharp.
- The partition with the fifteen b=0 tokens in one class and fifteen b=1 tokens in the other has exact A_4=19/2. Fifteen independently realizable Boolean outputs instead give the relaxed value 45/4. The mismatch is 7/4, and the relaxed value exceeds 171/16 by 9/16.
- The character-codeword convex hull at every input state gives an exact linear relaxation for a fixed partition, but retains the full input-state/output-code constraint. It does not prove the desired bound.
- Maximizing endpoint labels gives an exact row-range expression for unrestricted all-separated partitions when unused labels are allowed then removed. Dropping the none-sharp endpoint restriction gives only an upper relaxation for the target subcase.

The immutable KILL_DELIVERABLE_v1.md states and proves the exact claims. All claims have status self-audited at most; no independent-wave credit, family closure, target proof, or promotion is asserted.
