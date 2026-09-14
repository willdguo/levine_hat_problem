# Reconstruction work v1

Candidate; proof-blind; inputs are exactly RECON_INPUT_MANIFEST_v1.md.
No mathematical execution has occurred when this version is written.

## Mechanism derived from the definitions

Write t_x(a)=a dot x. The eight t_x lie in H: for each coordinate i, XOR of the four nonzero a with a_i=1 is zero. The mask 127 also lies in H because XOR of 1,...,7 is zero. Every nonzero t_x has four ones, so 127 is not a t_x. Their span therefore has dimension four. The defining map from F_2^7 to F_2^3, q maps to XOR of selected a, is surjective (its columns include 1,2,4), so H has dimension four. Thus H consists exactly of t_x and 127+t_x.

Mask t_y acts on the objective by row translation x maps to x+y, so preserves its maximum for each assignment. For the all-ones mask J let S(e,x) denote the original objective and T(e) the sum of e over all fourteen tokens, with multiplicities. Swapping all endpoints gives S_J(e,x)=T(e)-S(e,x)=T(e)-7+S(1-e,x). Hence max_x S_J(e,x)=T(e)-7+max_x S(1-e,x). Since E T(e)=7 and e maps to 1-e permutes all assignments, A3 is preserved. A GL frequency transport changes rows by the transpose of its matrix and hence preserves every assignment's maximum. Class renaming is also harmless. GL preserves H since XOR(Ma)=M(XOR a), so the specified operations form a group of 168*16=2688 token permutations (before class renaming).

Every partition has exactly one restricted-growth-string representation in the fixed token scan. With p_0=0 and each p_i between zero and 1+max of earlier entries, and each p_(2a-2) distinct from p_(2a-1), this traverses the exact complete domain once. Canonicalizing all 2688 group images and choosing the lexicographically least image yields the unique orbit representative. Exhaustive generation followed by the exact minimum test therefore gives one representative for each orbit, independently of scores.

The proposed reconstruction records every representative, including all low-score ones. An independent verifier can generate each recorded representative's complete orbit and find its canonical minimum, check that these minima are distinct and that every generated image is a separated partition, and add the orbit sizes. The independent exact domain cardinality by class count C is sum_(j=0)^7 (-1)^j binom(7,j) S(14-j,C), by inclusion-exclusion on the seven prohibited equalities. Each set of j prohibited equalities contracts j disjoint pairs and hence leaves 14-j labelled objects. The Stirling numbers S(n,C) follow S(n,C)=C*S(n-1,C)+S(n-1,C-1). Equal total counts for pairwise disjoint subsets of a finite domain establish complete coverage and validate all excluded objects independently of the enumerator's minimum test.

Scores are evaluated from the original definition. The first implementation will use Gray-code class-bit traversal and eight running row totals; the verifier will independently build row totals by subset recurrence and take eight maxima. Both include all rows and all class assignments. No numerical approximation is needed.

The high-score catalogue will retain every canonical fourteen-token tuple, its original exact score, and orbit identifier. Every retained member will also receive a direct original-objective score check. The nine nonsharp and five sharp seeds, their orbit cardinalities and disjointness, and the separately generated parity-mask literal sharp catalogue are separate exact boundaries to check.

## Remaining work

Implement, register, and run the exhaustive reconstruction and independent certificate verifier; inspect all outputs; write the full theorem and complete argument with exact artifact identities. These notes alone establish neither the claimed counts nor the classification.
