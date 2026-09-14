# CODING preparatory kill deliverable — KD-0001

Frozen output version: `KILL_DELIVERABLE_v1.md` / **KD-0001**.
Assignment version: **KB-0001**. Fixed statement: **S-0001**.
Classification: preparatory kill check; **no search-wave credit**.
Status of the new mathematical identities and witness calculations below: **candidate**. They have written exact derivations, but are not verifier-backed, promoted, or independently audited.

## Exact input manifest

The complete list of inputs actually read is:

1. `STATEMENT.md` — S-0001.
2. `ROUTES/CODING/KILL_BRIEF_v1.md` — KB-0001.
3. `ROUTES/CODING/BASELINE_AUDIT_AC0001.md` — AC-0001.
4. `ROUTES/CODING/BASELINE_FAILED_F0001.md` — F-0001.
5. `ROUTES/CODING/BASELINE_PROVED_P0001.md` — P-0001.

No other mathematical files, root registry, sibling-route artifacts, external sources, or prior campaign material were read. No subagents were used. No numerical experiment, enumeration, executable mathematical calculation, or public search was performed. Reading the inputs and writing this deliverable were the only filesystem operations. The evidence below is mathematical derivation.

## Version-bound verdict

**The full CODING mechanism in KB-0001 remains viable/inconclusive. Do not close the family.** Exact weighted decoding is a valid reformulation. The brief proposes an orientation-sensitive aggregate or joint enumerator, and the counterexamples below do not refute such a mechanism.

**A narrower shortcut is false:** the ordinary Hamming weight enumerator of the class-generated activation subspace, even together with the fixed simplex/Hadamard code's ordinary weight enumerator and all fifteen nonsharp hypotheses, does not determine the partition score. Two explicit partitions in the actual S-0001 target subcase have the same former enumerator and different exact scores.

Also false is any positive lower bound on the decoding defect for every individual class-bit state: the all-zero state always has defect zero. An aggregate expectation inequality remains possible.

These are obstructions to proposed auxiliary simplifications, not evidence against the target. Neither witness violates the target upper bound. No family-level failure or theorem resolution is claimed.

## Exact decoding reformulation

For an arbitrary all-separated partition in dimension d, let n=2^d-1 and let u_a and v_a be the distinct classes of (a,0) and (a,1). For a class-bit assignment e, put

    D(e) = {a != 0 : e_(u_a) != e_(v_a)},
    B(e) = #{a != 0 : e_(u_a) = e_(v_a) = 1}.

For a in D(e), define r_a(e)=e_(u_a). Let C_d be the binary simplex code consisting of c(x)=(a dot x)_(a != 0), with x ranging over all of F_2^d, including zero. Define the punctured decoding defect

    delta_d(e) = min_x #{a in D(e) : a dot x != r_a(e)}.

At a frequency whose endpoint bits both equal zero the score contribution is zero; if both equal one it is one; and at a discordant frequency it is one exactly when a dot x=r_a(e). Consequently, for every state,

    max_x S_e(x) = B(e) + |D(e)| - delta_d(e).

The distinct endpoint classes have independent fair bits at each individual frequency, so E B=n/4 and E |D|=n/2. No independence across frequencies is used. Therefore

    A_d(pi) = 3n/4 - E delta_d.

In particular the exact target is E delta_4 >= 9/16. The all-zero state has D empty and delta_d=0. Global class identities and all sixteen rows are retained in this reformulation.

For comparison with an unpunctured Hadamard formulation, let t_e be the thirty-bit activation mask and let w_x be the thirty-bit row (L_(a,b)(x)). Each w_x has weight 15, and

    S_e(x) = (|t_e| + 15 - d_H(t_e,w_x))/2,
    A_4(pi) = 15 - (1/2) E min_x d_H(t_e,w_x).

The thirty-bit row set is affine, rather than the fifteen-coordinate linear simplex code itself. This distinction and the constant-term labels must survive any code equivalence.

## Small paper checks: coordinate marginals do not suffice

In dimension one, the unique separated partition has two singleton classes. Its defect is always zero and its score is 3/4, agreeing with the identity.

In dimension two, label the three nonzero frequencies 1,2,3 with 3=1+2. The simplex code is the length-three even-parity code. Its projection on any proper subset is the full binary space, so delta_2=1 precisely when D contains all three frequencies and r has odd parity; otherwise delta_2=0.

For six singleton classes, the three discordance events are independent, each with probability 1/2, and r is uniform given full discordance. Thus E delta_2=1/16 and A_2=9/4-1/16=35/16.

For the two-class partition collecting all (a,0) in one class and all (a,1) in the other, only one of the four states has full discordance with odd r; hence E delta_2=1/4 and A_2=2.

At each individual frequency these two examples have the same distribution of the endpoint bits, discordance indicator, and desired bit. Their different decoding defects show why a coordinatewise independent received-word model cannot replace shared global bits.

## Two explicit dimension-four witnesses

Write a=(a_1,a_2,a_3,a_4) in F_2^4. For any function q on the fifteen nonzero frequencies, define a two-class partition pi_q by

    U_q = {(a,q(a)) : a != 0},
    V_q = {(a,1+q(a)) : a != 0}.

All additions in these class definitions are modulo two. This formula specifies every labelled token's class. Each class has size 15, and complementary tokens lie in different classes.

Define

    w_q(x) = #{a != 0 : a dot x + q(a) = 1}.

In the four equiprobable class-bit states, the best scores are respectively 0, 15, max_x w_q(x), and 15-min_x w_q(x). Therefore

    A_4(pi_q) = [30 + max_x w_q(x) - min_x w_q(x)]/4.       (1)

### Witness W0

Take q_0(a)=0 at every frequency. Then w_q0(0)=0, while w_q0(x)=8 for every nonzero x: a nonzero linear functional takes value one on exactly eight vectors, none of which is zero. Formula (1) gives

    A_4(pi_q0) = (30+8)/4 = 19/2.

### Witness WB

Take q_B(a)=a_1 a_2+a_3 a_4. Extend this formula to a=0, where its value is zero. For p,r in F_2 the elementary two-variable sum is

    sum_(s,t in F_2) (-1)^(st+ps+rt) = 2(-1)^(pr).

Indeed summing over t gives zero unless s=r, in which case it gives 2(-1)^(pr). Applying this independently to the two coordinate pairs yields

    sum_(a in F_2^4) (-1)^(q_B(a)+a dot x)
        = 4(-1)^(x_1 x_2+x_3 x_4).

Since q_B(0)+0 dot x=0, counting ones on all sixteen vectors is the same as counting ones on the fifteen nonzero vectors. Therefore

    w_qB(x) = 8-2(-1)^(x_1 x_2+x_3 x_4),

which has minimum 6 and maximum 10. Both values occur: x=0 gives 6, while x=(1,1,0,0) gives 10. Formula (1) gives

    A_4(pi_qB) = (30+4)/4 = 17/2.

### Verification of all fifteen nonsharp hypotheses

For either witness, restriction to any H_z leaves exactly two nonempty classes, each containing seven tokens. Its local A_3 is an average of four integer maxima, and therefore belongs to (1/4) Z. It cannot equal 81/16, because multiplying that number by four gives 81/4, not an integer. By the literal numerical sharpness criterion in S-0001, every one of the fifteen restrictions is nonsharp. This argument covers every hyperplane without a coordinate choice or orbit claim.

Both witnesses are thus all-separated, none-sharp partitions in the exact target domain. Their scores 19/2 and 17/2 are both below 171/16.

### The statistic that fails

For any partition pi, the activation masks form a binary linear subspace U(pi) of F_2^30, spanned by the disjoint class-indicator vectors. Its ordinary Hamming weight enumerator is

    W_U(z) = sum_(t in U(pi)) z^|t| = product_c (1+z^|c|).

For both W0 and WB it is exactly

    W_U(z) = 1+2z^15+z^30.

The fixed row code is the same in both examples, as are all class sizes and the truth of all fifteen nonsharp conditions. Nevertheless their scores differ by one. The enumerator W_U records activation weights while discarding the placement of those masks relative to the affine row code. Separate ordinary weight enumerators therefore do not determine the nearest-row statistic. This does not rule out a weaker bound obtainable from those statistics, and it does not rule out enumerators that retain the relevant orientation information.

## Local gap and where a joint mechanism must improve it

Using the admitted external rank-three gap theorem recorded in P-0001, nonsharp restrictions satisfy

    E delta_H = 21/4-A_3(pi|H) >= 7/32.

For every original state e, distances across all fifteen hyperplanes count each frequency seven times. Taking separate minima can only decrease the result, so

    delta_4(e) >= (1/7) sum_H delta_H(e).

Here local distances use the inherited global bits, including when some global classes are absent from a plane. Expectation gives only E delta_4 >= 15/32, equivalent to A_4 <= 345/32. The target requires a further 3/32 of expected defect. Thus calling the code reformulation a covering inequality does not by itself repair the known incidence shortfall. A new orientation-sensitive compatibility inequality is still required. Merely asserting the missing 3/32 would restate the unresolved burden.

## Decisive next test

First specify the proposed orientation-sensitive joint statistic, retaining each full global state e. One exact adequate statistic is the multiset, indexed by states, of polynomials

    P_e(z) = sum_(x in F_2^4) z^(#{a in D(e): a dot x != r_a(e)}).

The least exponent with nonzero coefficient is delta_4(e). Averaging these least exponents recovers the exact score through the proved decoding identity. Summing the polynomials over e before extracting least exponents is a different statistic and needs its own sufficiency argument.

The next decisive representational test is whether the proposed compressed joint enumerator distinguishes W0 from WB and reproduces both exact scores while preserving shared class bits. A proposal failing this test is refuted as an exact reformulation. Passing it keeps the mechanism viable; it does not establish the target. The subsequent substantive task is a separately stated, noncircular inequality exploiting the fifteen catalog exclusions to control this orientation-sensitive statistic and gain the missing 3/32. No such inequality is asserted here.

Any computational implementation of this test must first receive a named versioned source and plan, runtime estimate, timeout, log and output paths, and root registration under the original KB-0001 rule. This deliverable authorizes no unregistered computation.
