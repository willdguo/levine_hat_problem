# Four-class range bound — root candidate v1

Status: candidate. Complete paper argument proposed here, not yet verifier-backed. Root contribution, no independent-wave credit. Not an authorized input to the live independent W1R2 search agent.

Claim: every all-separated partition of Omega_4 into exactly four nonempty classes has A_4<=171/16, irrespective of sharpness. This is a special-class result and does NOT resolve S-0001.

Label the classes 0,1,2,3. For c define q_c(x)=sum_(a!=0) B_ca chi_a(x), where chi_a(x)=(-1)^(a dot x) and B_ca is +1 if (a,0) is in c, -1 if (a,1) is in c, and zero otherwise. Separation makes each frequency column have exactly one +1 and one -1. Write Q_S=sum_(c in S)q_c and R_S=max_x Q_S-min_x Q_S. All R_S are even integers: changing x changes each character by zero or two. The Fourier calculation from the definitions gives A_4=15/2+(1/4)E max_x sum_c epsilon_c q_c for independent fair signs. Pairing the sixteen sign states into eight complementary pairs, and using sum_c q_c=0, gives

    E max_x sum_c epsilon_c q_c = (1/8) sum_(S in K) R_S,
    K={{0},{1},{2},{3},{0,1},{0,2},{0,3}}.           (1)

The empty/full pair has zero range. Hence it suffices to prove sum_K R_S<=102.

## 1. Singleton range sum at most 56

For each c choose a maximum row x_c and minimum row y_c of q_c and put d_c=x_c+y_c. The class is nonempty and contains at most one token per frequency, so its nonzero Fourier coefficient vector is nonzero; q_c is nonconstant, implying d_c!=0. For each frequency a, put m(a)=#{c:a dot d_c=1}. Then

    sum_c R_{ {c} }
      =2 sum_(c,a:a dot d_c=1) B_ca chi_a(x_c)
      <=2 sum_(a!=0) min(2,m(a)).                       (2)

Indeed each frequency has only two incident classes, every contributing nonzero term is at most 1, and at most min(2,m(a)) such incidences can contribute.

Consider the linear map a -> (a dot d_0,...,a dot d_3) with image W<=F_2^4 of rank r. Every word in W occurs 2^(4-r) times as a ranges over F_2^4; the zero word contributes nothing, so including a=0 does not affect the sum. If r<=2, sum min(2,m(a))<=2(16-2^(4-r))<=24. If r=4, W is the entire four-bit cube; the sum is 4*1+6*2+4*2+1*2=26. If r=3, W is the kernel of its unique nonzero parity-check vector v. Since every d_c is nonzero, v cannot have weight one. According as v has weight 2,3,4, counting the eight words satisfying that parity check gives sum_(w in W)min(2,wt(w))=12,13,14, respectively. Multiplication by the fiber size 2 yields 24,26,28. For weight 2, the first two bits are equal and the other two are free: weights contribute 0,1,1,2,2,2,2,2. For weight 3, the first three bits have even parity and the fourth is free: contributions 0,1,2,2,2,2,2,2. For weight 4, the even-weight words contribute 0, six copies of 2, and 2.

Thus (2) is at most 56. Equality can occur only when r=3 and v=(1,1,1,1), and equality must hold in every frequency/term bound used in (2).

Each balanced-cut range R_S, |S|=2, is at most 16: for any two distinct rows their difference direction z is nonzero, exactly eight frequencies have a dot z=1, and the coefficient of each character in Q_S is in {-1,0,1}; the row difference is at most 2*8. If the singleton sum is below 56 it is at most 54 by even integrality, giving total<=54+3*16=102. It remains only to exclude singleton sum 56 with all three balanced-cut ranges 16.

## 2. Structure forced by singleton equality

Assume the singleton sum is 56. The image W of a -> (a dot d_c)_c is the even-parity three-dimensional subspace. Its kernel is {0,a_0} for some nonzero frequency a_0. For every pair of distinct classes c,d, exactly two frequencies map to the word e_c+e_d; call this pair E_cd. Every such frequency must have its actual class edge joining c,d: otherwise fewer than two incident classes contribute in (2). The two frequencies mapping to (1,1,1,1) have arbitrary actual class edges; the frequency a_0 is also arbitrary. These are the only three frequencies outside the six forced pairs E_cd.

For every a in E_cd, termwise equality in (2) gives

    B_ca=chi_a(x_c),  B_da=chi_a(x_d),
    a dot (x_c+x_d)=1.                                (3)

The final equation uses B_ca=-B_da. Choose a linear right inverse sigma:W->F_2^4 of the image map (choose preimages of a basis of W). For each unordered pair c,d let a_cd=sigma(e_c+e_d). This is one of the two frequencies in E_cd and is nonzero. These representatives obey every linear relation among their even-parity word labels.

## 3. The three balanced ranges cannot all be 16

Fix a balanced class subset S (two classes) and put z_S=sum_(c in S)d_c. This is nonzero because the only relation among the four d_c is their sum, so no two are equal. For the eight forced frequency occurrences whose class edges cross S, a dot z_S=1. For the other four forced occurrences, and for each of the three unforced frequencies, a dot z_S=0. Thus the eight forced crossing occurrences are exactly

    B_S={a:a dot z_S=1}.

The full support of Q_S contains B_S and at most the three unforced frequencies outside B_S. Suppose R_S=16 and take rows attaining that difference, with direction z. To attain 16, all eight frequencies a dot z=1 must lie in the support of Q_S and must align in sign at the maximum row. If z!=z_S, the two affine eight-sets {a:a dot z=1} and B_S intersect in exactly four frequencies: over F_2 the distinct nonzero normals are independent and the two equations have four solutions. Then the first eight-set would need four support frequencies outside B_S, but at most three exist. Hence z=z_S.

Let x_S be the maximum row for this range. At a_cd on a crossing class edge, with c in S and d outside S, its coefficient in Q_S is B_ca. Equality of the row difference at direction z_S requires B_ca chi_(a_cd)(x_S)=1. By (3),

    a_cd dot (x_c+x_S)=0.

The four representatives a_cd on a balanced cut sum to zero: their images e_c+e_d sum to zero (each of the four classes has two incidences), and sigma is linear. Therefore R_S=16 implies

    P_S:=sum_(c in S,d outside S) a_cd dot x_c=0.       (4)

Apply (4) to S={0,1},{0,2},{0,3}. In the sum of these three P_S, each edge incident with class 0 contributes the same endpoint term twice and cancels. Each of the three edges among classes 1,2,3 contributes a_cd dot(x_c+x_d)=1 by (3). Consequently

    P_{01}+P_{02}+P_{03}=1,

contradicting all three equations (4). At least one balanced range is therefore at most 14, since ranges are even. The total in the equality case is at most 56+16+16+14=102 as well.

Equation (1) now gives A_4<=15/2+102/32=171/16. All sixteen rows and original class identities were retained, and no sharpness hypothesis was used.

## Scope, dependencies, and next test

Mathematical dependencies: S-0001 definitions and elementary finite linear algebra/probability, with all specialized counts and compatibility steps supplied above. The component-averaging candidate is not a premise. Root's broad campaign context includes source intake and four route kill deliverables, but no result from another live family's W1 search is used here. This is a newly authored root proof, not resurrection of an unsaved proof as a premise.

Remaining gap to S-0001: class counts at least five remain, as do the full verification cadence and an explicit attainment witness for the eventual equality assembly. This special-class theorem is not campaign success. Decisive next test: audit the equality characterization in (2), the support argument forcing z=z_S, and the parity contradiction across the three balanced cuts. If sound, investigate whether an analogous cut-range compatibility certificate can cover higher class counts without assuming a false monotonicity under merging.
