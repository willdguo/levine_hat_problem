# MANY_CLASSES constructive W2 frozen deliverable v1

Claim status: **self-audited**. This is a proper partial theorem, not completion of the C>=10 subtarget or S-0001. No mathematical executable, numerical experiment, external source, child agent, or independent audit was used. Frozen on creation; subsequent mathematical changes require a new version or immutable supplement.

## 1. Results and exact remaining scope

For an all-separated S-0001 partition, put r=30-C. Let D be the span in F_2^4 of all frequency differences within a global class, and let s=dim D.

The following results are proved below from the S-0001 definitions.

1. **MC-W2-RANK1:** Every partition with s<=1 satisfies

   A4 <= 87077/8192 = 171/16 - 475/8192.

   In particular this covers all possible C=16,17,18 cases of difference rank one; lower class counts cannot have this rank.

2. **MC-W2-W4:** For every all-separated partition with r<=12, its row-averaged dual code has at most 77 words of weight four.

3. **MC-W2-C18-RANK4:** Every partition with C>=18 and s=4 satisfies

   A4 <= 171/16 - 503441/16777216.

4. **MC-W2-C18-COSETS:** The exact W1 eighteen-class obstruction family satisfies, for every one of its 2^8 endpoint orientation functions,

   A4 <= 682739/65536 = 171/16 - 17677/65536.

   Every member of this family is all-separated and none-sharp.

The first decisive test requested by the W2 brief therefore succeeds uniformly, with a substantial strict margin. The mechanism retains the exact signed row distribution rather than bounding every Fourier term absolutely. The rank-one lemma uses a different correlation-preserving mixture of the two row types. The full-rank lemma sharpens a structural code count and does not rely on the family result.

The inherited W1 theorem covers C>=19, at its self-audited status. Within C=18, arbitrary difference ranks two and three remain open in this deliverable. The missing levels 10<=C<=17 are not eliminated except for the rank-one portion just stated. The full C>=10 claim and S-0001 target are neither proved nor refuted here.

## 2. Provenance

The actual inputs are the eight files listed in INPUT_MANIFEST_W2_v1.md: S-0001, the W2 brief, the three baseline snapshots, and the exact W1 v2 deliverable/manifest/freeze bundle. W1 claims are self-audited inputs, not promoted premises. Every W1 identity used in a new result is reconstructed below. No rank-three gap theorem, contraction monotonicity, local independence, sharp-case reduction, or external source is a premise of these new upper bounds. The none-sharp certification of the explicit family uses only the literal catalog in S-0001.

Input SHA256 hashes:

| Input | SHA256 |
|---|---|
| STATEMENT.md | e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020 |
| SEARCH_BRIEF_W2_v1.md | 78816f08a0ba591a295f8824c378685698a266b0954de3999c817ef0b26e2a1d |
| BASELINE_AUDIT_AC0001.md | 74d5cd5f4fa40855e0825a07399af7a7bb8b2122a7f6b52b377296645500ee79 |
| BASELINE_FAILED_F0001.md | f247c09a7c6d0a988d746e752a7762092a947590cf5dd1e1f5e10f3635105911 |
| BASELINE_PROVED_P0001.md | f9b4e05f3e791535c36de88c77a647787a2ca2338c87f497b262ac7fb2dccc6a |
| SEARCH_DELIVERABLE_W1_v2.md | 43d06538207228fe57ae8c944afaed60ac728912a799cc183e6e484f7d707652 |
| INPUT_MANIFEST_W1_v1.md | d821dc4c1d2190f9dbada8bd6ef550b7dfa9e12459eac88562462b8321a19f1e |
| FREEZE_RECORD_W1_v1.md | cdfbb041190fdffb82c37524f765bfca26b55ead896d7984e386db90d3cc2a61 |

All names except STATEMENT.md are relative to ROUTES/MANY_CLASSES/.

## 3. Score and stop-loss identities with all original bits

Give each original class c the independent fair sign sigma_c=2e_c-1. For t=(a,b), put q_t=(-1)^b and

    h_c(x)=sum_{(a,b) in c} q_t (-1)^(a dot x),
    Z_x=sum_c sigma_c h_c(x).

Expanding e_c L_t(x) and summing the two opposite characters at every frequency gives, for every row and assignment,

    sum_t e_(c(t)) L_t(x)
      =15/2 + (1/4)sum_c |c| sigma_c - Z_x/4.

The middle term is independent of the row and has expectation zero. The joint sign law is invariant under simultaneous negation, so

    A4 = 15/2 + (1/4) E max_x Z_x.                         (3.1)

For every assignment of all original class signs,

    max_x Z_x <= 8 + sum_{x in F_2^4} (Z_x-8)_+.

Thus, with X uniform on all sixteen rows and independent of the signs,

    E max_x Z_x <= 8 + 16 E (Z_X-8)_+.                    (3.2)

The target follows whenever the last row-averaged stop loss is at most 19/64. No step assumes different rows or hyperplane restrictions are independent.

## 4. The entire difference-rank-one case

Suppose s=1 and D={0,d}, d!=0. Every class contains distinct frequencies by separation and lies in a coset of D, so every nonsingleton class is a pair with difference d. There are exactly r such pairs, and 30-2r singleton tokens. The nonzero frequencies other than d form seven disjoint pairs {a,a+d}. Each such frequency pair has four tokens and can support at most two nonsingleton classes, so r<=14. The tokens at frequency d are necessarily singleton.

For one paired class, its two characters either add or cancel according to the sign (-1)^(d dot x). Its coefficient h_c(x) therefore has magnitude two on precisely one of the two equally sized row sets and vanishes on the other. Let k of the r paired classes be active on the first row set; then r-k are active on the other. At a fixed row, singleton contributions are independent fair signs, and active paired contributions are independent signs multiplied by two. The exact averaged stop loss is therefore

    H_r(k) = [ E(T_(30-2r)+2S_k-8)_+
               +E(T_(30-2r)+2S_(r-k)-8)_+ ]/2,            (4.1)

where each T_n and S_j is a sum of the indicated number of independent fair signs. The two displayed distributions compute separate row expectations; they do not replace the joint row process by independent copies.

Here is a useful mixture reduction that is about distributions, not about modifying a partition. Put m=14-r and

    F(j)=E(T_2+2S_j-8)_+.

Two independent fair signs have the same distribution as 2J epsilon, where J is an independent fair bit and epsilon is a fair sign. Grouping the 2m surplus singleton signs into pairs therefore gives

    E(T_(2+2m)+2S_k-8)_+ = E_J F(k+J),

where now J has the binomial distribution Bin(m,1/2). Since m-J has the same distribution as J, (4.1) becomes exactly

    H_r(k) = E_J [F(k+J)+F(14-k-J)]/2.                    (4.2)

Consequently every possible r and orientation count k is bounded by the maximum of the fifteen values [F(j)+F(14-j)]/2. This includes r=0: all classes are singleton, and the same formula with m=14,k=0 applies. It therefore covers s=0 as well.

The remaining values have a short exact binomial evaluation. Write eta=T_2/2, which takes -1,0,1 with probabilities 1/4,1/2,1/4. For even j,

    F(j)=2E(S_j-4)_+ + (1/2)Pr(S_j=4),

and for odd j,

    F(j)=2E(S_j-4)_+.

Indeed the added eta crosses the kink at four only when S_j=4. The table follows by summing (j-2i-4) binom(j,i)/2^j over its positive terms:

| j | F(j) |
|---:|---:|
| 0,1,2,3 | 0 |
| 4 | 1/32 |
| 5 | 1/16 |
| 6 | 7/64 |
| 7 | 5/32 |
| 8 | 27/128 |
| 9 | 17/64 |
| 10 | 83/256 |
| 11 | 49/128 |
| 12 | 3631/8192 |
| 13 | 2063/4096 |
| 14 | 9253/16384 |

For explicit checks of the largest entries, the positive-part numerator for S_12 is 8+6*12+4*66+2*220=784, and its boundary coefficient is binom(12,4)=495, giving F(12)=(4*784+495)/8192. For S_13 the numerator is 9+7*13+5*78+3*286+715=2063. For S_14 the positive-part numerator is 4126 and the boundary coefficient is 2002, giving F(14)=(2*4126+1001)/16384.

Using symmetry j<->14-j, the numerators of [F(j)+F(14-j)]/2 over the common denominator 32768 are, for j=0,...,7,

    9253, 8252, 7262, 6272, 5824, 5376, 5248, 5120.

Thus H_r(k)<=9253/32768. Equations (3.1)--(3.2) give

    A4 <= 19/2 + 4*(9253/32768)
       = 87077/8192
       = 171/16 - 475/8192.

This proves MC-W2-RANK1 uniformly over every legal orientation and class arrangement. No local restriction condition was needed.

## 5. Reconstructed dual code and its weight-four count

At a uniform row X define the thirty signs

    Y_t=q_t sigma_(c(t)) (-1)^(a_t dot X).

Choose a reference frequency in each class. The linear map from the C class bits and four row bits to these thirty token signs has rank C+s: one reference per class supplies independent class coordinates, and subtracting references leaves exactly the space D of within-class differences. The token signs are therefore uniform on an affine binary code whose annihilator is

    U={u: every class meets supp(u) evenly,
           and XOR_{t in supp(u)} a_t=0}.

It has dimension r-s. A weight-two word would use two equal frequencies in one class, which separation forbids. All words have even weight. Singleton coordinates vanish on U. Nonsingleton classes contain at most 2r tokens because n<=2(n-1) for n>=2. These facts prove minimum nonzero weight four and maximum support size 2r.

For a finite set A of n distinct frequencies, let m_A(v) count its unordered pairs with nonzero difference v, and Q(A) its zero-XOR four-element subsets. Then

    sum_v m_A(v)=binom(n,2),
    m_A(v)<=floor(n/2),
    sum_v m_A(v)^2=binom(n,2)+6Q(A).                     (5.1)

For the last identity, two distinct pairs with the same difference are disjoint and form a zero-XOR quadruple. Every such quadruple has three pairings, so sum_v binom(m_A(v),2)=3Q(A).

If A_c is the frequency set of class c, a weight-four dual word either is a zero-XOR quadruple in one class or selects pairs of the same difference from two distinct classes. Hence

    W4=sum_c Q(A_c)+sum_{c<d} sum_v m_(A_c)(v)m_(A_d)(v). (5.2)

We next prove bounds that use only distinctness within a class; global frequency multiplicity constraints may be dropped in this counting upper bound.

### 5.1 Exact adequate bounds on one class

The following Q_n are upper bounds for Q(A) when |A|=n:

| n | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Q_n | 0 | 0 | 1 | 1 | 3 | 7 | 14 | 14 | 18 | 26 | 39 | 55 |

For n=5, the bound m<=2 in (5.1) gives 6Q=sum m(m-1)<=sum m=10, so Q<=1. For n=7 and n=8 the same argument gives respectively 6Q<=2*21 and 6Q<=3*28, hence Q<=7 and Q<=14.

For n=6, m(v)=3 implies A+v=A. If this occurred for two distinct nonzero differences, A would be invariant under a four-element subgroup, forcing |A| to be divisible by four. Thus at most one difference has multiplicity three; all others have multiplicity at most two. Since sum m=15, sum m^2<=9+2*12=33, and (5.1) gives Q<=3. The cases n<=4 are immediate.

For n>=9, let B=F_2^4\A and k=|B|=16-n. There are 140 zero-XOR quadruples in F_2^4. Exactly 35 contain a given point, seven contain a given pair, and one contains a given triple. Inclusion-exclusion gives the exact formula

    Q(A)=140-35k+7binom(k,2)-binom(k,3)+Q(B).             (5.3)

Using the already proved bounds for 3<=k<=7 yields the last five entries of the table. The counts 140,35,7 follow respectively by choosing any triple and dividing by four, choosing two of the other fifteen points and dividing by three, and choosing one of the other fourteen points and dividing by two.

For two class sets of sizes n,m, their pair-count inner product is at most

    min(floor(n/2)binom(m,2),
        floor(m/2)binom(n,2), sqrt(E_n E_m)),              (5.4)

where E_n=binom(n,2)+6Q_n. The first two bounds use (5.1); the third is Cauchy-Schwarz. In particular E_5=16, E_6=33, E_7=63.

### 5.2 All class sizes at most six

Write p,h,k,j,l for the numbers of classes of sizes 2,3,4,5,6. Their total excess is

    r=p+2h+3k+4j+5l<=12.

Put r_c=|A_c|-1. Every cross term in (5.2) is at most r_c r_d, with just these three allowances:

    sizes (4,4): at most 12 = 3*3+3;
    sizes (5,6): at most 22 = 4*5+2;
    sizes (6,6): at most 33 = 5*5+8.

All claims follow from (5.4), except the useful (4,6) bound which we check directly. A four-set either is a zero-XOR affine plane, with pair multiplicities two on three differences, or has six pair multiplicities one. A six-set has at most one multiplicity three and all others at most two. The inner products are therefore at most 2*(3+2+2)=14 in the first case and 3+5*2=13 in the second; both are at most 3*5. For (5,6), Cauchy-Schwarz gives sqrt(16*33)<23, hence the integer upper bound 22. For (5,5), it gives 16=4*4. The remaining size pairs satisfy the asserted r_c r_d bound directly from the first two terms of (5.4).

Subtracting each class's binom(r_c,2) from binom(r,2), and adding its Q_n allowance, proves

    W4 <= binom(r,2)-h-2k-5j-7l
          +3binom(k,2)+2jl+8binom(l,2).                 (5.5)

If l=0 then k<=4 and -2k+3binom(k,2)<=10; the other omitted terms are nonpositive. If l=1 then k<=2, j<=1, and the excess over binom(r,2) is at most -7-3j-h<=-7. If l=2 then k=j=0 and that excess is -6-h<=-6. Higher l is impossible. Thus W4<=66+10=76 when every class has size at most six.

### 5.3 A class of size at least seven

There is at most one class of size greater than seven, and no class can exceed thirteen because r<=12. Choose a largest class of size n. The remaining excess is at most b=13-n. For an upper bound we can fill an unused excess budget with abstract new size-two classes: the nonnegative expression (5.2) only increases, and its estimates require only distinct frequencies within each class. This device is solely an upper bound on a counting expression and is not an asserted legal coarsening or refinement of the original partition.

Thus it suffices to check integer partitions of b, with each part a denoting one remaining class of size a+1. The following table lists every such partition and the resulting bound from (5.2)--(5.4), including the largest class's Q_n. For the 7+7 case use the norm bound E_7=63. All other entries can use the first two bounds in (5.4) and the Q_n table.

| Largest n | Remaining excess partitions, in displayed order | Corresponding W4 bounds |
|---:|---|---|
| 7 | 6; 5+1; 4+2; 4+1+1; 3+3; 3+2+1; 3+1+1+1; 2+2+2; 2+2+1+1; 2+1+1+1+1; 1+1+1+1+1+1 | 77,61,53,49,57,47,44,43,39,38,40 |
| 8 | 5; 4+1; 3+2; 3+1+1; 2+2+1; 2+1+1+1; 1+1+1+1+1 | 77,61,57,52,47,44,44 |
| 9 | 4; 3+1; 2+2; 2+1+1; 1+1+1+1 | 55,45,41,37,36 |
| 10 | 3; 2+1; 1+1+1 | 49,39,36 |
| 11 | 2; 1+1 | 41,37 |
| 12 | 1 | 45 |
| 13 | empty | 55 |

For example, sizes 8 and 6 contribute at most Q_8+Q_6+4binom(6,2)=14+3+60=77. Sizes 7 and 7 contribute at most 7+7+63=77. Sizes 7,4,3,2 contribute at most 7+1+(18+9+3)+(6+2+1)=47. The table exhausts the remaining budgets zero through six, without a placement or orientation assumption.

Together with (5.5), this proves MC-W2-W4: W4<=77 for all r<=12.

## 6. Consequence for C>=18 and full difference rank

We reconstruct the required Fourier certificate. For thirty independent fair signs B_t and any support u, finite character orthogonality gives

    E F(Y)=sum_{u in U} epsilon_u E[F(B) product_{t in u}B_t],
    epsilon_u=(-1)^(sum_{t in u}b_t).                     (6.1)

Indeed the density of the affine token-sign code relative to independent signs is the sum of the characters on the right: it equals |U| on the affine code and zero elsewhere. Thus orientations are retained in (6.1), and absolute values below are a proved relaxation.

Set F(B)=(sum_t B_t-8)_+, and let fhat_w be its Fourier coefficient on a support of size w. For even w>=2, average over two support signs first. If T is the sum of the other twenty-eight signs, the second difference is

    [(T+2-8)_+ +(T-2-8)_+ -2(T-8)_+]/4
      =(1/2)1_{T=8}.

Consequently

    fhat_w=H mu_(w-2),
    H=(1/2)Pr(T=8)=13123110/2^29,

where mu_j is the product moment of j signs conditioned on eighteen plus and ten minus signs among twenty-eight. Its exact generating identity is

    binom(28,j)mu_j=[z^j](1+z)^18(1-z)^10
                  =[z^j](1+z)^8(1-z^2)^10.              (6.2)

For the support range 4<=w<=24, the required bounds are

    |mu_2|=1/21=:c4,
    |mu_j|<=11/1365=:c6  for even 4<=j<=22.

For completeness, the numerators for j=2,4,6,8,10,12,14 over denominators binom(28,j) are

    18, -165, 468, -279, -1522, 4539, -6120.

Their respective denominators are

    378, 20475, 376740, 3108105, 13123110, 30421755, 40116600.

They follow by the binomial product in (6.2); mu_(28-j)=mu_j because the product of all conditioned signs is one. This supplies j=16,18,20,22 as well and proves the displayed bounds by rational comparison. In particular no unlisted large-weight coefficient is being dropped at r=12.

The independent coefficient is

    fhat_0=2^(-30)sum_{i=0}^{10}(22-2i)binom(30,i)
           =176827484/2^30.

As an arithmetic check, the sum with weights 20-2i through i=9 is 70809280; sum_{i=0}^9 binom(30,i)=22964087 and 2binom(30,10)=60090030, giving the stated numerator.

Now assume r<=12 and s=4. Then dim U=r-4<=8, so N=|U|-1<=255. All nonzero weights lie between four and twenty-four. MC-W2-W4 and c4>c6 therefore give

    sum_{u!=0}|mu_(|u|-2)|
      <= W4*c4+(N-W4)*c6
      <=77/21+178*(11/1365)
       =2321/455.                                       (6.3)

Combining (3.2), (6.1), and (6.3),

    E max_x Z_x
      <=8+176827484/67108864
           +(13123110/33554432)*(2321/455)
       =847582960/67108864
       =51/4-503441/4194304.

For the rational check, 13123110/455=28842 and 28842*2321=66942282. Equation (3.1) proves

    A4<=171/16-503441/16777216.

This proves MC-W2-C18-RANK4 for all endpoint orientations. The proof includes disconnected class graphs, parallel edges, singleton classes, and every frequency placement.

## 7. Every orientation of the explicit C18 obstruction family

Choose a basis e1,e2,e3,e4, put D=span(e1,e2), P=e3+D, Q=e4+D. For arbitrary functions phi_P,phi_Q:D->F_2, form the four classes

    P_0={(e3+d,phi_P(d)):d in D},
    P_1={(e3+d,1+phi_P(d)):d in D},
    Q_0={(e4+d,phi_Q(d)):d in D},
    Q_1={(e4+d,1+phi_Q(d)):d in D}.

All fourteen other tokens are singleton classes. There are eighteen classes, and every complementary pair is separated. These functions allow all 2^8 endpoint orientations of the W1 family, including relabelings of the two classes in a coset.

Every hyperplane functional nonzero on D meets each of P,Q in two frequencies. Its restriction has four nonempty large-class intersections and six singleton classes, hence ten classes. A nonzero functional vanishing on D takes values (1,0), (0,1), or (1,1) on (e3,e4). The first two restrictions have two whole large classes and six singleton classes, hence eight classes; the last has fourteen singleton classes. This accounts for all fifteen hyperplanes, including local disappearing classes. Every literal sharp template in S-0001 has at most six classes, and its allowed transports and endpoint swaps preserve that count. Hence every orientation here is none-sharp.

Let q_P(d)=(-1)^phi_P(d), and similarly q_Q. For t, a character of D, write

    F_P(t)=sum_{d in D}q_P(d)t(d),
    F_Q(t)=sum_{d in D}q_Q(d)t(d).

The two class signs on P contribute their difference times (-1)^(e3 dot x)F_P(t). Their difference is 2eta_P with eta_P distributed as -1,0,1 with probabilities 1/4,1/2,1/4. The same holds independently for Q. At a fixed row the fourteen singleton contributions are fourteen independent fair signs T_14. The translation characters can be absorbed into the symmetric eta variables. Thus the exact row law is

    Z_x =_law T_14 +2F_P(t)eta_P+2F_Q(t)eta_Q.            (7.1)

There are only two possible absolute-value profiles for the transform F of four signs. If q has an even number of minus signs, it is one of the eight signed characters of D, so its transform has one value of magnitude four and three zeroes. If q has an odd number of minus signs, multiplying by any character preserves odd parity, so every transform value has magnitude two. Call these profiles a spike and a flat profile. This exhausts all orientations and does not assume the signs of transform coefficients are positive.

Let g(a)=E(T_14-a)_+. Direct binomial expansion gives

    g(0)=24024/16384,
    g(4)=4126/16384,
    g(8)=244/16384,
    g(12)=2/16384,
    g(a)=0 for a>=14.

Symmetry gives g(-a)=g(a)+a. For example, the positive weights for g(4) are 10,8,6,4,2 against binom(14,i), i=0,...,4, giving 10+112+546+1456+2002=4126. For g(8) they give 6+4*14+2*91=244.

Convolving at most two lazy variables in (7.1) gives the following complete table. Each eta and eta' is independent, with the stated three-point law.

| Added variable V | E(T_14+V-8)_+ |
|---|---:|
| 0 | 244/16384 |
| 4eta | 4616/65536 |
| 8eta | 6128/16384 |
| 4eta+4eta' | 42000/262144 |
| 8eta+4eta' | 131070/262144 |
| 8eta+8eta' | 228876/262144 |

For verification, the numerators over denominator 16 for the last three expectations expressed in g are respectively

    g(0)+4g(4)+6g(8)+4g(12)+g(16),
    g(-4)+2g(0)+3g(4)+4g(8)+3g(12)+2g(16)+g(20),
    g(-8)+4g(0)+6g(8)+4g(16)+g(24).

Substituting the displayed g values gives 42000, 131070, and 228876 over 262144. The first two nontrivial single-variable rows follow from [g(4)+2g(8)+g(12)]/4 and [g(0)+2g(8)+g(16)]/4.

The restriction t of a uniform row to D is uniform on four characters. There are exactly four magnitude-profile combinations, with their averaged stop losses shown over denominator 1048576:

| P and Q profiles | Numerator |
|---|---:|
| Spikes at the same t | 240588 |
| Spikes at distinct t | 203904 |
| One spike and one flat | 186462 |
| Both flat | 168000 |

For example, coincident spikes give one quarter of the last row of the preceding table plus three quarters of its first row; a spike and a flat give one quarter of its 8eta+4eta' row plus three quarters of its 4eta row. Thus the maximum is

    E(Z_X-8)_+ <=240588/1048576=60147/262144.

Equations (3.1)--(3.2) prove

    A4 <=15/2+(1/4)(8+60147/16384)
       =682739/65536
       =171/16-17677/65536.

This proves MC-W2-C18-COSETS. The failed W1 absolute-Fourier certificate is not retried: its obstruction is resolved here by an exact signed distribution whose Walsh profiles force simultaneous cancellations across rows.

## 8. Decisive next tests and limits

At C=18 the difference rank can be one, two, three, or four. Rank one and rank four are now covered by new complete lemmas, and rank two contains the entire explicitly resolved obstruction family. The still missing arbitrary rank-two and rank-three cases should not be declared routine.

A concrete next structural test is the following. If s=2, every class lies in a four-frequency coset. At a row its absolute Walsh coefficients have these exact profiles: size two gives two values 2 and two zeroes; size three gives one 3 and three 1s; size four gives either one 4 and three zeroes or four 2s. Singleton coefficients are always 1. At total excess twelve, a proof can try to bound the row stop loss uniformly over all assignments of these profiles, while retaining any needed frequency and endpoint compatibility. A relaxation that permits arbitrary profile placement must be proved to contain every original partition; if its bound fails, that failure is only an obstruction to the relaxation.

For s=3, each class lies in an eight-frequency coset. The improved W4<=77 bound alone does not settle the fixed absolute-Fourier certificate because dim U can be nine. A next count of weight-six words must be coupled to the weight-four count or replaced by an exact signed row analysis. No such bound is asserted here.

These are precise next tests, not missing lines claimed to be routine and not a restatement promoted as a proof. No mathematical run is proposed for immediate execution. Any later executable test requires its own named source/runner, complete scope, expected runtime, timeout, EVIDENCE/MANY_CLASSES logs/outputs, and root preregistration before execution.

## 9. Self-audit and freeze

- All sixteen rows, all thirty labelled tokens, and every original global class bit are retained throughout.
- The target none-sharp condition is never replaced by a condition on individual classes. It is explicitly checked for all fifteen restrictions of the coset family; the other upper bounds do not need it.
- The distribution mixture in Section 4 is an exact identity of row marginals followed by linear averaging, not an assertion that rows are independent or that a modified partition is admissible.
- The auxiliary budget padding in Section 5 is confined to a nonnegative pair-count expression. It does not assert monotonicity of A4 under merging or splitting.
- The universal W4 bound permits arbitrary class placement and even drops global frequency multiplicity; this enlarges the counted configuration class and keeps the upper-bound direction.
- The rank-four code argument accounts for weights through twenty-four, arbitrary orientation characters, and all code dimensions allowed by r<=12.
- Every arithmetic table has an explicit binomial or pair-count derivation. No mathematical execution occurred.
- These results have self-audited status only. They require fresh verification and the campaign's promotion procedure before use as promoted premises. No cross-family review has run.

End of frozen W2 v1 mathematical deliverable.
