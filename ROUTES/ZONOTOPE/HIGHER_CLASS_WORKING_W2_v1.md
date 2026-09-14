# ZONOTOPE higher-class continuation candidate — W2-v1

Status: **candidate** for the proposed next assertion below. This is an explicitly unsolved continuation, saved separately from the complete four-class theorem. It uses only the exact inputs listed in INPUT_MANIFEST_W2_v1.md and the proofs personally authored in WORKING_W2_v1.md and SEARCH_DELIVERABLE_W2_v1.md. No new external input was read.

Theorem Z4 in SEARCH_DELIVERABLE_W2_v1.md proves the complete four-class bound. Sections5 and6 of that frozen document also contain two complete bounded proofs: a five-class example with singleton half-range sum30, and necessary incidence/orientation constraints on pair cuts with half-range8 at that singleton-saturated boundary.

The unresolved next assertion is:

    If C=5 and sum_i r_i=30, then sum_(i<j) r_ij<=72.

This would give the target bound only in this boundary subcase, since the exact score is 15/2+(sum singleton + sum pair)/32. It does not cover singleton sum<=29 or C>=6. No claim is made that it follows merely from the proved maximum-degree-two condition for saturated pair cuts.

The concrete mechanism is to use the even-weight five-bit frequency model forced by singleton saturation. Its ten weight-two frequencies are class edges ij, with orientations specified by a tournament c_ij+c_ji=1. Each of five weight-four frequencies p_i must choose an edge between active singleton signs of opposite values. At most four such unordered choices exist per p_i. Pair saturation requires both high-frequency incidences (the edge p_i uses j and p_j uses i) and the equations c_ik+c_jk constant over the other three classes. Remaining maximizing row directions must also be controlled to bound pair ranges below8 quantitatively.

A decisive next test is a proof of the displayed pair-sum inequality from this full parametrization, or an exact orientation/edge choice and row-range certificate violating it. Any claimed target refutation would additionally need all fifteen nonsharp checks. The parametrization has at most 2^10*4^5 candidates before eliminating impossible sign patterns; this is a theoretical count only. No executable mathematical computation has been written or run, and no future run is authorized or registered by this document.

Exact open gap: derive the required total pair deficit of eight from the upper bound80. The proved saturated-pair graph maximum degree two only forces at least five pair ranges below8, which by integrality yields a deficit of at least five. At least three further units still require an orientation argument or control of nonsaturated ranges. No extrapolation to arbitrary class counts is established.
