# ZONOTOPE W2 working record

Status: candidate. Assignment ZONOTOPE-W2-0001. Mathematical inputs are exactly INPUT_MANIFEST_W2_v1.md. Full target remains unresolved.

## Starting point

For four classes, A_4=15/2+(1/16) sum r(S), where S runs through four singleton and three balanced cuts and r(S)=range(Q_S)/2. W1 proved r(S)<=min(cut-size,8), and proved the target when E_deg+L_bal>=3 or when the class graph is bipartite. New work must obtain a compatibility deficit for nonbipartite graphs in the remaining regime.

## Proposed local mechanism

Choose maximizing row pairs (x_S,y_S) for all cut ranges simultaneously, and write z_S=x_S+y_S. For each frequency edge ij, the contribution to the cut-range total is a signed sum over the four class cuts that separate i from j. The orientations of those four contributions arise from the same ordered endpoint pair, so signs cannot be optimized independently. Seek a universal bound on this frequency contribution in terms of the row-pair geometry, and a sharper bound when orientations force local catalog structure.

## New singleton compatibility lemma (candidate, complete proof saved)

For every all-separated four-class partition in dimension four,

    r_1+r_2+r_3+r_4 <= 28.

Choose row pairs (x_i,x_i+z_i) attaining r_i, with z_i nonzero (if q_i is constant, any distinct pair attains its zero range). Define h_i(a)=(chi_a(x_i)-chi_a(x_i+z_i))/2. An edge with endpoints i,j contributes at most min(2,t(a)) to sum r_i, where t(a) is the number of ones in (a dot z_1,...,a dot z_4). This remains true with arbitrary endpoint orientations: its contribution is a signed h_i(a)-h_j(a).

Let r be the rank of z_1,...,z_4. The image code has dimension r, and each word has 2^(4-r) preimages. Ignoring orientations, the sum of min(2,t(a)) is 32-2^(5-r)-2^(4-r) n_1, where n_1 is the number of weight-one words in the image. For r<=2 this is <=24. For r=4 the image is the full four-bit space, n_1=4, giving 26. For r=3 its image is a hyperplane v dot p=0, n_1=4-weight(v), and the bound is 28-2 n_1<=28. Equality requires v=1111. Thus singleton sum 28 requires rank three and z_1+z_2+z_3+z_4=0, with the image equal to the even-weight code.

## Orientation incompatibility at the remaining equality boundary (candidate)

If the sum of all seven half-ranges were >=52, the singleton bound 28 and three balanced bounds 8 force equality in all four. In the rank-three even code there are two frequencies for each weight-two pattern e_i+e_j; both must have edge endpoints exactly i,j, and their singleton contributions must both equal +1. The two preimages differ by the unique nonzero annihilator a_0 of span(z_i). Consequently chi_a(x_i+x_j)=-1 on each of these two frequencies, and a_0 dot(x_i+x_j)=0. Translating all x_i by x_1 puts them in Z=span(z_i), and endpoint orientation changes by a common character can be absorbed consistently.

For a balanced cut ij|kl to have half-range 8, its maximizing difference w must annihilate the four frequencies forced to have endpoints ij or kl. Those four span a three-dimensional frequency subspace, so w=z_i+z_j uniquely. Its eight contributing frequencies are exactly the forced cross edges. Their orientation saturation asks for a linear functional g on the even-weight code agreeing with f_i(p)=a dot x_i on the two cross patterns incident to i and with f_j on those incident to j. The four cross patterns sum to zero. Therefore

    f_i(e_k+e_l)+f_j(e_k+e_l)=0.

Singleton saturation on pattern e_i+e_j says

    f_i(e_i+e_j)+f_j(e_i+e_j)=1.

Writing s_i=f_i(1111), their sum gives s_i+s_j=1. Repeating for the complementary side gives s_k+s_l=1. Thus saturation of all three balanced cuts would demand s_i+s_j=1 for all six class pairs, impossible for four bits (already any triangle contradicts). Hence the total sum is <=51, because all half-ranges are integers.

This yields the full four-class bound A_4<=171/16 without using nonsharpness, subject to careful final self-audit of the coordinate/character transport above. No executable mathematical computation has run.

## Higher-class boundary: explicit five-class singleton saturation

Use frequency space E={p in F_2^5: sum p_i=0}, with indices in Z/5Z, and row space F_2^5/<11111>. Let z_i=[e_i], x_i=[e_(i+1)+e_(i+2)]. Every nonzero frequency is either e_i+e_j or p_k=11111+e_k. For a weight-two frequency, use endpoints i,j and give its b=0 endpoint to i exactly when j-i mod5 lies in {3,4}; otherwise give b=0 to j. For p_k, use ordered endpoint classes (k+1,k-1).

At each frequency incident to i, its endpoint sign B_(i,p) equals chi_p(x_i), and p dot z_i=1. Thus q_i(x_i)-q_i(x_i+z_i)=2 deg(i)=12. Every degree is six, so each r_i=6 and sum_i r_i=30. Consequently the singleton bound 28 is false already at C=5, the smallest possible class count for this obstruction. This is an obstruction to that auxiliary extension, not to S-0001; no nonsharp classification is claimed.

The next concrete mechanism is to add pair-cut saturation constraints. For C=5 the exact cut sum is five singleton plus ten pair half-ranges, and the target requires total <=102. If all five singleton ranges saturate their degrees, the singleton maximizing-difference map must be the even-weight five-bit code. Each weight-two frequency is then forced to join its two active classes. If pair cut ij has half-range 8, its maximizing difference must be z_i+z_j; its six forced cross-edge frequencies and the two weight-four frequencies missing i or j must all saturate. In particular the chosen edge at p_i must be incident to j and that at p_j incident to i. The graph of saturated pair cuts therefore has maximum degree two. Additional orientation equations are necessary: after choosing coefficient representatives c_i with c_ii=0, singleton saturation yields c_ij+c_ji=1; pair saturation requires c_ik+c_jk constant for all k outside {i,j}. These are concrete tournament and high-frequency edge constraints, not an assumption of the desired average inequality. They still do not prove the requisite total deficit eight from the naive pair bound 80.
