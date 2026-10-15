# Heavy-core concentration for full-labelled finite graphs

Version 1. 2026-10-08 UTC. Candidate finite-object packet; no audit, promotion, gate inheritance, or claim about an infinite game. Frozen on delivery. The candidate search source is exposed guidance, not a mathematical premise. All mathematical ingredients used in this proof are established below.

## 1. Objects, probability law, and theorem

Let d be any integer at least 1, let N=2^d and q=N-1, and let A=F_2^d\{0}. All logarithms are natural. Let V be a finite set. For each a in A choose an ordered pair (u_a,v_a) of distinct elements of V. This is a loopless oriented multigraph with exactly one edge of each nonzero label a. Different labels can have the same unordered endpoint pair; orientations are arbitrary and fixed. Degrees and edge counts always count multiplicity. Vertices with no incident edge are allowed.

Give every vertex v an independent uniform bit e_v in F_2. For every x in the entire ambient space F_2^d, including zero, define

    L_e(x) = sum_{a in A} 1{e_{u_a}=a dot x and e_{v_a}=1+a dot x},
    delta_e = min_{x in F_2^d} L_e(x).

Dot products and bit expressions are over F_2; counts, distances, and inequalities are real or integer expressions as appropriate. Every expectation below is under the original uniform law on all 2^{|V|} vertex-bit patterns. The minimum defining delta is taken separately for each realized pattern, before expectation.

For a fixed deterministic H subset V, let B be the number of edges with both endpoints in H, C the number with exactly one endpoint in H, and M the number with neither endpoint in H. Thus B+C+M=q. Let S subset A be the labels of the C crossing edges. Delete only the B internal edges. For v outside H, let D_v be its degree in this retained graph; equivalently D_v=deg_G(v). Define

    T = sum_{v outside H} D_v^2,
    W(S) = max_{t in F_2^d} |{a in S: a dot t=1}|,
    D(S) = |S|-W(S).

For the empty set S, these definitions give W(S)=D(S)=0. For any real r write r_+=max(r,0).

The following conclusions hold.

1. For every such fixed H,

    E delta >= [M+D(S)]/4 - sqrt(T log N/2)
             >= [M+(C-N/2)_+]/4 - sqrt(T log N/2)
             >= (q-1)/8 - B/4 - sqrt(T log N/2).                (1)

2. If E delta<q/20, every fixed H satisfies

    B+sqrt(8T log N)>3q/10-1/2.                               (2)

In particular, the graph-determined set

    H_400={v in V: deg_G(v)>q/(400 log N)}

has fewer than 800 log N vertices and spans more than q/10-1/2 edges. The spanned-edge count includes all parallel labels. More quantitatively, if E delta<=q/20-r with r>0, H_400 spans at least q/10-1/2+4r edges.

3. If the graph is simple, meaning no two labelled edges have the same unordered pair of endpoints, then E delta>=q/20 for every d>=32. For every d>=1 such a simple graph satisfies

    E delta >= q/20-(2^31-1)/20.                              (3)

4. Let k>=1 be an integer. If every nonempty induced subgraph has a vertex whose degree within it, counting parallel edges, is at most k, then in every d>=1,

    E delta >= q/20-C(k),
    C(k)=200k[log(8000k)-1]+3/20.                             (4)

This includes simple k-degenerate graphs and also multigraphs with this multiplicity-counting degeneracy. Degeneracy of the simple support alone does not meet the hypothesis for a multigraph.

No conclusion E delta>=q/20 is asserted for all loopless multigraphs. No game bridge is asserted.

## 2. Conditioning and exact crossing-label mean

Fix H before sampling any vertex bits. It may depend on the deterministic graph, labels, and orientations. Let L'_e(x) be the loss after deleting the B edges internal to H and let delta'_e=min_x L'_e(x). Every summand deleted is nonnegative, so, for each e and x,

    L_e(x)>=L'_e(x), and consequently delta_e>=delta'_e.       (5)

Condition on the complete heavy-bit vector h=(e_v)_{v in H}. For any specified h and light-bit vector l, the original product probability of (h,l) is 2^{-|H|}2^{-|V\H|}. Consequently h has its original uniform distribution, and conditional on h all light bits are still independent fair bits. This remains true with isolated vertices, empty H, or empty V\H.

A light-light edge has distinct endpoints, so for a fixed row its conditional expected loss is 1/4. For a crossing edge a, let j(a) be its endpoint in H, and let r_a be zero for orientation from H to V\H and one for the reverse orientation. Put b=a dot x. In the first orientation the loss requires h_{j(a)}=b and a prescribed fair light bit; in the second it requires h_{j(a)}=1+b and a prescribed fair light bit. Thus both cases give conditional mean

    (1/2)1{b=h_{j(a)}+r_a}.

Define the target word z_h in F_2^S by

    z_h(a)=1+h_{j(a)}+r_a,

and the restricted row word c_x|S by c_x(a)=a dot x. Let dist be Hamming distance. Since two bits agree with h+r precisely when they disagree with 1+h+r, linearity of expectation gives the exact identity

    mu_h(x):=E[L'_e(x)|h]
            =M/4+(1/2)dist(z_h,c_x|S).                        (6)

This uses no independence between distinct edges. In particular shared light endpoints, shared heavy endpoints, and parallel edges do not change it.

The map h -> h+1_H complements every heavy bit and is a bijection of equally likely heavy patterns. It sends z_h to its coordinatewise complement. Hence the distribution of z_h is complement invariant. If S is empty its unique word equals its complement, so the same assertion remains valid, including when H is empty. Orientations have not changed. This is a fact about the conditional-mean target words, not an invariance assertion for the realized losses L_e.

## 3. Restricted-code estimate, established directly

Let C_S={c_x|S:x in F_2^d}. Distinct ambient rows may give identical restricted words. All ambient rows remain allowed, and this possible repetition makes no difference to a minimum distance. For w in F_2^S define d(w,C_S)=min_x dist(w,c_x|S).

If bar(c_y|S) denotes the complementary word, then

    dist(c_x|S,bar(c_y|S))
      =|S|-|{a in S:a dot (x+y)=1}|.

Indeed, at each coordinate the two displayed words differ exactly when a dot x=a dot y. Every t in F_2^d occurs as x+y (take x=t,y=0). Therefore the smallest distance between a word in C_S and a complemented word from C_S equals D(S).

For any w, choose codewords p,r attaining d(w,C_S) and d(bar w,C_S), which is possible because these sets are finite and nonempty. At each coordinate where p differs from bar r, either p differs from w or w differs from bar r. Counting coordinates yields

    D(S)<=dist(p,bar r)
          <=dist(p,w)+dist(w,bar r)
          =d(w,C_S)+d(bar w,C_S).                            (7)

For a complement-invariant random word Z, averaging (7) gives

    E d(Z,C_S)>=D(S)/2.                                     (8)

For any nonzero t choose a coordinate where t is one. Adding that coordinate's unit vector pairs every vector a in F_2^d with a vector having the opposite value of a dot t. Exactly N/2 vectors therefore have a dot t=1, and none of those is zero. For t=0 none has value one. Since S subset A, this proves

    W(S)<=min(C,N/2), and D(S)>=(C-N/2)_+.                   (9)

Using (6), then (8) for the actual z_h distribution, gives

    E_h min_x mu_h(x)=M/4+(1/2)E_h d(z_h,C_S)
                    >=[M+D(S)]/4.                          (10)

Also M+(C-N/2)_+>=M+C-N/2=q-B-N/2. Since N=q+1,

    [M+D(S)]/4 >=[M+(C-N/2)_+]/4
                >=(q-1)/8-B/4.                             (11)

These arguments cover empty S, restrictions that identify rows, and d=1 without any exceptional code hypothesis.

## 4. Conditional concentration with the exponential constant proved

We first establish the exponential estimate needed here. If a finite-support random variable U has mean zero and is contained in an interval of length c, set psi(s)=log E exp(sU). Differentiating the finite sum shows that psi'(s) is the mean of U under probabilities proportional to exp(sU), and psi''(s) is its variance under those probabilities. For any variable Y in an interval [a,b], with midpoint m, expansion of the square gives

    E[(Y-m)^2]=Var(Y)+(EY-m)^2>=Var(Y).

The left side is at most (b-a)^2/4. The tilted variable still lies in the same interval, so psi''(s)<=c^2/4. Since psi(0)=psi'(0)=0, for s>=0 two integrations yield

    log E exp(sU)=int_0^s (s-t)psi''(t)dt<=s^2 c^2/8.         (12)

The same bound for negative s follows by applying the nonnegative case to -U. The argument also works for conditional finite-support distributions and for c=0.

Fix h and a row x. Enumerate the light vertices v_1,...,v_m, including isolated vertices if present, and reveal their independent bits in that order. Let F=L'_e(x), Z_i=E[F|h,e_{v_1},...,e_{v_i}], and U_i=Z_i-Z_{i-1}, with Z_0=mu_h(x). Conditional on a prefix, E[U_i|prefix,h]=0 by averaging the next bit. Changing just e_{v_i} can affect only indicators for edges incident to v_i; each changes by at most one, so the change in F has absolute value at most D_{v_i}. Coupling the remaining independent bits identically for the two choices of e_{v_i} shows that their two conditional means differ by at most D_{v_i}. Thus, given the prefix, U_i has range length at most D_{v_i}.

Apply (12) conditionally to -U_i. Repeatedly average over the last increment and then the preceding ones. Because sum_i U_i=F-mu_h(x), this gives, for lambda>0,

    E[exp(lambda(mu_h(x)-L'_e(x)))|h]
       <=exp(lambda^2 T/8).                                 (13)

For completeness the logarithmic averaging step can be derived directly. The inequality log u<=u-1 for u>0 follows by integrating 1/t between 1 and u: for u>=1 the integrand is at most 1, and for u<=1 it is at least 1 with the limits reversed. Thus for any positive finite-support Y,

    E log Y-log EY=E log(Y/EY)<=E(Y/EY-1)=0.                  (14)

Let A_x=mu_h(x)-L'_e(x) and let Y=sum_{x in F_2^d} exp(lambda A_x). Pointwise, lambda max_x A_x<=log Y. Applying (14) conditionally and then (13), using exactly N ambient rows, yields

    E[max_x A_x|h]
      <=(1/lambda)log sum_x E[exp(lambda A_x)|h]
      <=log N/lambda+lambda T/8.                            (15)

There is no independence assumption between rows. For T>0, choose lambda=sqrt(8 log N/T); the right side becomes sqrt(T log N/2). This choice is valid since d>=1 implies log N>0. For T=0 all D_v vanish; no retained edge exists, since each retained edge has at least one light endpoint. In particular L'_e(x)=mu_h(x)=0 and every A_x=0. The same bound holds directly. More generally the martingale has zero increments in this case.

For every coloring and every row,

    L'_e(x)=mu_h(x)-A_x>=min_y mu_h(y)-max_y A_y.

Taking the minimum on the left, averaging over the light bits conditional on h, and then averaging over h, proves

    E delta >=E delta'
             >=E_h min_x mu_h(x)-sqrt(T log N/2).             (16)

Combining (16), (10), and (11) proves all three lines of (1). This order of operations retains the original minimum before expectation. No exchange of a random minimum with an expectation has been assumed.

## 5. Threshold estimates and necessary core

Let K>0 be any real number, and set

    Delta=q/(K log N),   H_K={v:deg_G(v)>Delta}.

Here Delta>0. Every loopless edge contributes one to each endpoint's degree, even with multiplicity, so the total degree is 2q. If H_K is nonempty, summing the strict threshold inequalities gives |H_K|Delta<2q. If H_K is empty, |H_K|=0<2K log N directly. Hence always

    |H_K|<2K log N.                                         (17)

Every light vertex has D_v=deg_G(v)<=Delta, and the sum of light degrees is C+2M<=2q. Therefore

    T<=Delta sum_{v outside H_K}D_v<=2qDelta,
    sqrt(T log N/2)<=q/sqrt K.                              (18)

No assumption Delta>=1 is used. If it is less than one, all nonisolated vertices are heavy and T=0, consistently with these formulas. Isolated vertices contribute zero everywhere.

For an arbitrary fixed H, if E delta<q/20, the last line of (1) is strictly less than q/20. Rearranging and multiplying by four yields

    B+4sqrt(T log N/2)>3q/10-1/2.

As 4sqrt(T log N/2)=sqrt(8T log N), this proves (2). Specializing to H_K and using (18) gives the necessary condition

    B>(3/10-4/sqrt K)q-1/2.                                 (19)

Taking K=400 gives (17) with 800 log N and (19) with q/10-1/2, exactly the asserted necessary core. If E delta<=q/20-r, the same rearrangement uses a non-strict inequality and yields B>=q/10-1/2+4r. The core conditions are necessary only; nothing in the proof constructs low-loss colorings or violating objects from these conditions.

## 6. Multiplicity-counting degeneracy bound

Suppose every nonempty induced subgraph has a vertex with internal degree at most k, counting multiplicity. Any induced subgraph on h vertices has at most kh edges: remove such a vertex, charge to it all edges incident to it that remain, and continue until there are no vertices. Each edge is charged once, when its first endpoint is removed, and each removed vertex receives at most k charges. This argument also covers h=0 and disconnected or isolated vertices.

Apply this to the induced graph on H_K. It gives B<=k|H_K|<=2kK log N. Substituting this and (18) into (1), using non-strict relaxations, gives

    E delta >=(q-1)/8-(kK/2)log N-q/sqrt K.

For K=400 this is

    E delta >=3q/40-1/8-200k log(q+1).                        (20)

Set a=200k>0 and A=40a=8000k. Applying the already proved inequality log u<=u-1 to u=(q+1)/A gives

    a log(q+1)<=a(log A-1)+(q+1)/40.

Using this in (20) proves

    E delta >=q/20-a(log A-1)-(1/8+1/40)
             =q/20-{200k[log(8000k)-1]+3/20},

which is (4). This is a finite inequality in all dimensions d>=1, not an asymptotic estimate with unchecked small cases. Simple-support degeneracy cannot replace the stated hypothesis because the charging argument counts each parallel edge separately. A multiplicity-counting 0-degenerate loopless graph has no edges: otherwise take its induced subgraph on all vertices incident to an edge, each of which has degree at least one. Thus k=0 is impossible for the present q>=1 objects and is not needed in (4).

## 7. All simple graphs and explicit small dimensions

Now assume only simplicity, with no degeneracy bound. Write h=|H_400|. The h vertices have h(h-1)/2 unordered pairs, at most one edge per pair, so

    B<=h(h-1)/2<=h^2/2<320000(log N)^2.                      (21)

The strict final inequality follows from (17) and log N>0; it holds also for h=0. Combining (21), (18) with K=400, and (1), and relaxing a strict inequality if necessary, yields

    E delta >=3q/40-1/8-80000(log N)^2.                      (22)

We verify a sufficient dimension threshold by elementary integer comparisons. Since log 2=int_1^2 dt/t<1, (log N)^2=(d log 2)^2<d^2. For all integer d>=32,

    2^d>=3200000d^2+6.                                      (23)

At d=32 this is the direct integer comparison 4294967296>=3276800006. To establish the inductive step, for d>=3 we have 2d^2>=(d+1)^2, since d^2-2d-1=(d-1)^2-2>=2. Thus doubling the right side of (23) is at least 3200000(d+1)^2+6. Induction proves (23) for every d>=32. In that range q=2^d-1>=3200000d^2+5, whence

    q/40>=80000d^2+1/8>=80000(log N)^2+1/8.

Equation (22) gives E delta>=q/20. For 1<=d<=31, every realized loss and minimum is nonnegative and q<=2^31-1. Therefore

    E delta>=0>=q/20-(2^31-1)/20.

For d>=32 the stronger conclusion already proved implies the same additive inequality. This establishes (3) for all d>=1. No small-dimensional enumeration, numerical computation, or asymptotic premise is used.

The theorem's domain begins at d=1. If one separately adopts the empty d=0 convention, A is empty and L_e(x)=delta_e=0; threshold expressions involving log N are then undefined and are not asserted. This convention is unnecessary for any result above.

## 8. Scope and evidence boundary

The proof has retained all original vertex-bit patterns with their probabilities, every ambient row, arbitrary fixed orientations, parallel-edge multiplicity where permitted, empty restricted label sets, isolated vertices, T=0, and every dimension in the stated domain. The only complement symmetry invoked was proved for the conditional crossing-target distribution. Concentration was derived from the actual conditional product law.

The exposed W4 candidate source supplied guidance about the conclusions and a proposed approach. It is not a dependency of any assertion: deletion, conditional mean, restricted-code inequality, exponential constant, threshold estimate, degeneracy count, and dimension threshold have all been proved in this document. The source's historical references and next-test suggestions are not adopted as premises or claims. This packet proves only the stated generic finite-object results. It supplies no infinite-game bridge, unrestricted multigraph target theorem, production credit, independent audit, or promotion.
