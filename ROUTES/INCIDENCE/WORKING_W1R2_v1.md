# INCIDENCE-W1R2 working record v1

Status: **candidate and incomplete**. This is a fresh replacement assignment; no prior W1 claim is a premise and no credit is asserted.

The allowed inputs have been read and recorded in `INPUT_MANIFEST_W1R2_v1.md`. No mathematical computation is planned at this stage. Work will use paper proofs and save finished pieces promptly.

Target mechanism: obtain a quantitative lower bound on shared-bit expected incidence mismatch using proper-subset compatibility certificates. The intended first lemma charges pairwise incompatibility to the total local deficit at a global maximizing row; its hypotheses and right side will be independently evaluable from pairs of induced restrictions. A second intended component seeks explicit positive-loss cylinder events from inconsistent affine circuits, with event probabilities determined by the global class identifications. Neither intended assertion is yet claimed proved here.

The full target remains the universally quantified S-0001 none-sharp bound. The unresolved near-maximum regime from the preparatory check is D < 21/32. Merely rewriting the target as E Delta + D >= 21/32 is not a new result.

## Saved proved piece 1: fractional compatibility packing

Status: **self-audited**, not independently audited. For fixed shared class bits e, put f_H(x)=S_(H,e)(x), m_H=max_x f_H(x), and, for a nonempty subset B of the fifteen planes, lambda_B(e)=sum_(H in B) m_H-max_x sum_(H in B) f_H(x). If nonnegative weights w_B satisfy sum_(B containing H) w_B<=1 for every H, then

    Delta(e) >= sum_B w_B lambda_B(e).

Proof: choose a row x* maximizing the global score and put d_H=m_H-f_H(x*)>=0. Incidence gives Delta=sum_H d_H. For every B, lambda_B<=sum_(H in B) d_H, since the joint maximum is at least the value at x*. Multiply, sum, and use each capacity bound and d_H>=0. Weights may depend on e because the proof is pointwise. Fixed weights may consequently be averaged under the actual shared global bits. For all 105 pairs the uniform weights 1/14 are feasible. This is a proper-subset certificate, with no original global maximum in lambda_B when B is proper.

## Saved proved piece 2: an exact hole in pair certificates

Status: **self-audited**, not independently audited. In the all-singleton partition, activate only tokens (1,0),(2,0),(3,0), with 3=1+2, and turn every other class off. The score is x_1+x_2+(x_1+x_2 mod 2), whose maximum is 2. Three hyperplanes contain the span of frequencies 1,2,3; four contain only frequency 1; four contain only frequency 2; four contain only frequency 3. Thus the sum of local maxima is 3*2+12=18 and Delta=18-14=4.

Every pair lambda is zero. Two singleton-frequency demands are simultaneously satisfiable. A full-triangle local function has maximum 2 attainable while satisfying any prescribed one of the three singleton demands, and two full-triangle functions have the same maximizing rows. These cases exhaust all pairs. The state belongs to a none-sharp all-separated partition: every local restriction has fourteen singleton classes, while the sharp templates have at most six.

Triple packing recovers the entire loss. For t in {0,4,8,12}, take B_t={H_(1+t),H_(2+t),H_(3+t)} with low-bit-first labels. These four disjoint triples comprise the twelve singleton-frequency planes. Each has lambda=1 because it asks for the three inconsistent demands x_1=x_2=x_1+x_2=1. Unit weights on these four triples give Delta>=4. This proves that pairwise compatibility alone can miss a positive statewise loss, and that proper-subset higher compatibility is materially stronger.

## Saved proved piece 3: exact circuit states

Status: **self-audited**, not independently audited. Let T be a minimal nonempty linearly dependent set of distinct nonzero frequencies in F_2^4; its size k is 3, 4, or 5 and its rank is k-1. Suppose a shared bit assignment makes the complementary endpoints different exactly at frequencies T, and let t_a=e_(c(a,0)) at those frequencies. If sum_(a in T) t_a is odd, the resulting k nonconstant affine terms are minimally inconsistent: any k-1 can be simultaneously maximized but all k cannot. Consequently the global nonconstant maximum is k-1. A hyperplane containing T has local maximum k-1; every other hyperplane meets T in an independent set and has local maximum |H intersect T|. There are 2^(5-k)-1 hyperplanes containing T, including zero such hyperplanes when k=5. Constants cancel by sevenfold incidence. Hence

    Delta(e)=7-(2^(5-k)-1)=8-2^(5-k),

namely 4, 6, or 7 for k=3,4,5. If the displayed parity is even, all terms are consistent and Delta=0. The full probability and graph-cut certificate will be written in the immutable deliverable.
