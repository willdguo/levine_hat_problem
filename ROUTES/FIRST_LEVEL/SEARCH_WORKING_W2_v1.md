# FIRST_LEVEL W2 working derivation — v1

Initial proof-first direction, saved immediately after allowed input reads. Let R_aff,4 consist exactly of (14), every affine contraction (27), and every signed/permuted instance of (20) in W1. These are necessary constraints for common-output arrays and contain every physical maximizing row map. The original endpoint labels must be retained in applying them.

The search will first investigate structured parity-cell moment arrays. The old four-cell tetrahedral witness is not enough: prescribed masses and affine contractions must be checked for every real direction. One possible new effective constraint uses eight disjoint cells indexed by parity-even sign vectors on four original class coordinates; its support bound is three by the nearest-parity calculation. A genuine advance requires either a demonstrable strengthened bound, or a new complete feasible obstruction to R_aff,4; merely rephrasing all support inequalities is not a result.

All derivations are provisional until proved in the frozen deliverable. No executable mathematical computation is authorized or used at this point.

## Exact binary-coarsening reduction

Write y_x=(p_x,m_1(x),...,m_C(x)), and z_e=(1,e_1,...,e_C). The prescribed-mass affine contractions are equivalent to every subset sum y_S lying in the input-cube zonotope Z={2^(-C) sum_e theta_e z_e: 0<=theta_e<=1}. Indeed the positive-part support is E(alpha+t.e)_+, and normalization gives sum_x(alpha p_x+t.m(x))=alpha. Hence affine total variation is exactly sum_x(alpha p_x+t.m(x))_+<=E(alpha+t.e)_+. The left side is max_S (alpha,t).y_S. Support separation gives the equivalence. An elementary finite-dimensional separation proof can be included without invoking an external source. For exactly three nonzero output cells, it is enough to check the three singleton vectors: pairs are complements, and Z is symmetric about (1/2,0,...,0). This gives a finite constructive all-direction proof whenever each single cell has an explicit scalar channel q_i(e) in [0,1].

For C=3 the full signed/permuted four-cell family reduces to the two parity tetrahedra and all assignments of the three supported rows to their vertices. The zero option is redundant because each tetrahedron sums to zero. Thus 2*4^3=128 inequalities exactly cover the family on a three-cell support. This provides a manageable source for a bounded witness search; any proposed output remains to receive an exact proof, including rational reconstruction and prescribed scalar means.

## Proposed computation, not yet executed

Named source: EVIDENCE/FIRST_LEVEL_W2/search_three_cells_v1.py. It searches 500 deterministic integer support directions using a 24-variable linear program; each cell has an independent scalar channel on the 8 sign inputs, with only total mass and first moments shared. All 128 four-cell inequalities are imposed. This is a candidate-generation program, not a proof. Expected runtime <=30 seconds if scipy is available; hard timeout 60 seconds; stdout/stderr log EVIDENCE/FIRST_LEVEL_W2/search_three_cells_v1.log; JSON witness EVIDENCE/FIRST_LEVEL_W2/search_three_cells_v1.json. Root registration is required before execution.

## Complete proof of the coarsening equivalence

Let the input cube be uniform, z_e=(1,e), and Z={E theta(e)z_e:0<=theta<=1}. This is the convex hull of finitely many subset sums of the input atoms, hence compact and convex. Its support in direction h=(alpha,t) is E max(0,h.z_e), because each theta(e) optimizes independently. A vector y is in Z iff h.y<=E(h.z_e)_+ for every h: the forward direction is immediate; for the reverse, if y is outside Z choose a closest point z0 in Z. The inequality (y-z0).(z-z0)<=0 for all z in Z follows by considering the squared distance along the segment from z0 to z. Therefore h=y-z0 strictly separates y from Z.

For normalized output vectors y_x with sum_x y_x=(1,0), the affine contraction is equivalent, using |u|=2u_+-u, to sum_x(h.y_x)_+<=E(h.z_e)_+. The left side equals max_S h.y_S. Thus every contraction is equivalent to y_S in Z for every S. All prescribed means are retained. In the three-cell case Z is invariant under y -> (1,0)-y by replacing theta with 1-theta. Empty/full subsets are immediate, pairs complement singletons, proving sufficiency of three separate scalar-channel witnesses. This proof covers arbitrary real h; it samples no direction.

The same observation verifies every scalar sign-valued output coarsening with its prescribed mean and all first coefficients: for signs sigma_x in {-1,1}, take S={x:sigma_x=+1}. If y_S=E theta z, define randomized Boolean mean g(e)=2theta(e)-1 in [-1,1]. Then E g=2p_S-1 and E e_c g=2m_c(S). Thus affine contractions give exact *convexified* scalar Boolean feasibility including the mean. This does not assert deterministic Boolean feasibility on the original finite cube unless each theta is 0/1; randomization is the correct convex hull for support optimization.

## New finding: four-cell redundancy

The affine contractions already imply every W1 four-cell inequality. For each signed tetrahedron vertex v on three selected original coordinates, the scalar event bound from h=(-1,v) gives v.m(S)-p(S)<=E(v.e-1)_+=1/4: among the eight selected sign triples, only e=v contributes, with value two. Summing this over four disjoint cells gives sum_i v_i.m(S_i)<=sum_i p(S_i)+1<=2. This covers all signed coordinate permutations, all disjoint subsets, empty cells, and arbitrary extra coordinates. Thus R_aff,4 is exactly R_aff, not a strictly stronger family.

Root reviewed the named candidate source and the binary-coarsening proof and confirmed prior registration. Approved runtime is /Users/williamguo/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python3. The saved runner search_three_cells_runner_v1.py imposes subprocess timeout 60 seconds and writes the required log. Floating-point search remains discovery only.

## Registered computation outcome

The saved runner exited in about 0.45 seconds with code 1. Its unchanged log records ModuleNotFoundError: No module named 'scipy'. No optimization completed and no witness JSON was produced. The analytic construction below did not derive from executable mathematics. Root instructed that no environment recovery is needed if the proof supplies the deliverable; no rerun has occurred.

## Seven-cycle construction

Use C=7 and seven distinct output rows x_i. Set p_i=1/7 and m_c(x_i)=(delta_(c,i)-delta_(c,i+1))/7, cyclic indices modulo seven. All remaining output rows have p=m=0. Coordinate bounds and zero column sums hold. If a physical common channel existed, coordinate equality would force output i only on epsilon_i=+1, epsilon_(i+1)=-1. The two constant-sign inputs allow no output, contradicting normalization.

For any subset S of the seven cyclic indices, m(S) has +1/7 at a run start and -1/7 just after a run end, with zero elsewhere. By complement symmetry it suffices that s=|S|<=3. If there are r runs, there are n=2r distinct boundary signs and 1<=r<=s. Put delta_j=the signed boundary input signs and W_n=sum_j delta_j. Their required signed moments are all 1/7, and required scalar mass is p=s/7. Let T be the scalar threshold rule selecting the largest W_n values, fractionally on a tied layer, with E T=p. Then T depends symmetrically on delta, and E(delta_j T)=F_n(p)/n, where F_n(p)=E(W_n T). Mix T with the constant rule p with weight lambda=n/(7 F_n(p)); this gives mass p and every required boundary moment 1/7 whenever F_n(p)>=n/7. Other input-coordinate moments vanish by independence.

The entire finite table is:

|s|r|n|p|F_n(p)|n/7|
|1|1|2|1/7|2/7|2/7|
|2|1|2|2/7|1/2|2/7|
|2|2|4|2/7|39/56|4/7|
|3|1|2|3/7|1/2|2/7|
|3|2|4|3/7|3/4|4/7|
|3|3|6|3/7|15/16|6/7|

For n=2 the positive layer is W=2 with mass1/4; F=2p up to p1/4 and F=1/2 from there to1/2. For n=4 positive layers have W4 mass1/16 and W2 mass4/16; hence at2/7, F=4/16+2(2/7-1/16)=39/56, and at3/7 F=4/16+8/16=3/4. For n=6 positive layers have W6,4,2 and masses1,6,15 over64; their total mass22/64=11/32<3/7<1/2, so F=(6+24+30)/64=15/16. Every inequality in the table is exact. Complementing the channel proves subsets larger than3. Empty/full channels are constants0/1. Therefore all affine directions pass with the prescribed masses; the redundancy lemma supplies every four-cell inequality.

## New effective constraint and exact gap

For k distinct input coordinates c_i in a cycle and k disjoint output sets X_i, every physical common output satisfies sum_i (m_(c_i)(X_i)-m_(c_(i+1))(X_i)) <= 2(1-2^(1-k)). Pointwise its contribution is bounded by max(0,max_i(epsilon_(c_i)-epsilon_(c_(i+1)))). This is2 on every nonconstant cyclic sign assignment and0 on the two constant assignments. Extra coordinates and unassigned output mass do not affect the bound. For k=7 the bound is63/32, while the relaxed construction gives2, an exact gap1/32. The physical support value63/32 is attained when the seven cells are available: choose a + to - transition whenever one exists and an arbitrary cell on the two constant inputs.

## Exact endpoint test for a literal row embedding

Choose row labels x_1=0,x_2=e_1,x_3=e_2,x_4=e_3,x_5=e_4,x_6=e_1+e_2,x_7=e_3+e_4 in F_2^4. Then beta_(a,c)=(chi_a(x_c)-chi_a(x_(c-1)))/7. Every nonzero character is nonconstant on these seven rows because0 and a row-coordinate basis are included. A nonconstant cyclic +/- sequence has transitions in both directions, so the exact class range in every one of the fifteen frequency rows is4/7. The unrestricted endpoint maximum for this specific relaxed array is consequently60/7; the corresponding total normalized score is15/2+15/7=135/14, below171/16 by117/112. Thus this witness does not obstruct the desired endpoint bound at51/4 and is not presented as a target-admissible partition or target refutation. It establishes strictness of the mass-aware relaxation and provides a new constraint that this relaxation cannot imply.
