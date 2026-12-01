# Review of the marked diffuse and middle comparison

**Object.** The assertion is the strengthened bound
\(\mathbb E|Z|+(3/5)\mathbb E(|Z|-23/10)_+\le\sqrt{32/45}\)
for finite zero-sum-triple sign sums of variance one whose maximum
coordinate magnitude is at most \(151/200\). The absolute-value
statement by itself would not suffice for the separate marked induction.
I checked the following files on November 26, 2026.

| File | SHA-256 |
|---|---|
| marked_middle.py | 1fd97f21b15420a1b81f5e0af60a6e4a82573cc8cf824e5ec0e68e0525541141 |
| middle_cf.py | 240aaaede28939aecccdf0639a2bb471caf913bba0c60ea5efeabd344e95c7da |
| CHARACTERISTIC_CERTIFICATES.md | 8e4927d6d3cfbdf3495b4fba0654aa79873e7c2e5cd766e94d7a2ff6a4dbdd10 |
| marked_middle_receipt.json | 1a2530ae33fc2211e500a7b88dd582e1ea693916a2d670c219fb4628cf99d610 |

**Fourier comparison.** For a symmetric unnormalized input of variance
\(N^2\), averaging the two shifted absolute values gives
\(\mathbb E(|V|-hN)_+=\mathbb E|V+hN|-hN\). The Fourier coefficients
of the two triangular waves therefore have factor
\(d_k=1+\lambda\cos(k\pi hN/B)>0\). Because \(0<hN<B\), evaluating
the series at \(0,hN\) gives the exact sum of \(d_k/k^2\). With every
triple and hence the full characteristic function bounded below by
\(-1/8\), extracting this constant costs precisely the factor \(9/8\)
on the wave's constant term. Every omitted correction is nonnegative.
The pointwise wave error is bounded by twice the excess outside its
principal interval. Positive and negative subgaussian tail integration
gives the unequal \(B-hN\) and \(B+hN\) thresholds used in the code.

**Lattice comparison.** At a nonzero sampled cosine product, round each
phase divided by \(\pi\) to its nearest integer and call the integer
vector \(v\). Its squared norm \(k\) has the parity of the product sign.
In the negative case some triple has integer coordinate sum odd, hence
\(\pm1\), because each residual has magnitude \(<1/2\) in these units.
At its residual mean \(\pm\pi/3\), the inequality
\((\log\cos x)''\le-1\) gives the factor \(1/8\) and restores a
\(\pi^2/3\) squared-norm allowance. The orthogonal projection of \(v\)
onto the balanced-triple subspace has squared norm at most \(k-1/3\).
Writing \(\ell\) for the length of the phase vector divided by \(\pi\),
Cauchy--Schwarz thus bounds the residual sum of squares minus \(1/3\)
below by \((\ell-\sqrt{k-1/3})^2\). This argument works also when
the projection has squared norm strictly smaller than \(k-1/3\):
one applies Cauchy--Schwarz to the scalar product before squaring the
radial difference. The positive case retains the even lattice squared
radii \(2j\). The verifier brackets the two nearest candidate radii
in each branch. Rounding these distances down and exponentials up
preserves their upper-bound direction. A zero cosine product causes
no difficulty. The small-phase case uses concavity of
\(\log\cos(t\sqrt{x})\) in \(x\) for its lower bound; only the upper
Gaussian cap is multiplied by a negative head factor.

**Grid and continuum.** For \(b\le1/2\) the four tested diffuse
frequencies lie inside the positive-cosine regime. Otherwise rescale
the largest coefficient to one. The full box contains every relevant
point since \(N^2\le4\) and the head variance is at least \(3/2\).
The minimum squared norm on a box uses the largest smaller head
coordinate and smallest residual standard deviation; the maximum
uses the opposite endpoints. At a retained center, residual
coefficients obey both \(1+\Delta s\) and \(\sqrt{2/3}\,s\), even if a
center itself has a tail coordinate larger than one. Fix the same
unit residual direction for the center and test point. Their coefficient
distance before normalization is bounded by
\(d=\sqrt{2(\Delta a)^2+(\Delta s)^2}\). Their normalized Euclidean
distance is at most \(d/\min(N,N')\), since for coefficient vectors
\(w,w'\) of norms \(N,N'\) one has
\(\|w-w'\|^2=(N-N')^2+NN'\|w/N-w'/N'\|^2\). The
normalized marked objective is \((1+\lambda)\)-Lipschitz. Thus
\((4/3)d\) dominates the loss for \(N,N'\ge\sqrt{3/2}\). When a tail
variance is zero its direction can be chosen arbitrarily. The rational
value \(21081851/25000000\) used for acceptance is strictly below the
target. I checked the cosine interpolation, exponent clipping, phase
correction, signed product rounding and monotone normalization of the
returned rational bound. A fresh Python process in a new temporary
directory replayed the two source files above and produced a
byte-identical receipt: the diffuse branch passed, 5,820 middle boxes
were accepted, 101 were outside, and the maximum split depth was 20.

**Scope.** I wrote the complementary large-head induction and proposed
the tail mark. I did not author the middle verifier. This review had
prior exposure to the scalar problem and is not a proof-blind or
cross-model audit. The two marked ranges concern the scalar inequality
for triangle-supported coefficients; extension to arbitrary hat
strategies is a separate mathematical question.
