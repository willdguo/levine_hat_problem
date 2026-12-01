# A uniform parameterization at the perfect-anchor endpoint

Let \(\epsilon=1-M\) (distinct from the checkpoint's rejection
probability \(\epsilon/2\)). Fix \(0<\epsilon\le e\le1/10\) and suppose
the finite physical strategy is in the sparse alternative with \(S>5/8\).
Use
\[
 \alpha=A/\epsilon,\quad v=U/\epsilon,\quad
 z=(w-1/4)/\epsilon,\quad w=1/4+\epsilon z.
\]
The bounds in PLAN.md give \(0\le v\le\alpha\le2\),
\(-1/[4(1-3e)]\le z\le1/[4(1-4e)]\), and \(\alpha\le1\) when
\(z\le0\). They follow also by substituting \(M=1-\epsilon\) in
the two density thresholds and observing that \((7M-5)/(3M-2)\le2\).
In this domain \(A\le2e\le1/5<M-1/2\), so the maximal two-high line carries
type 17 throughout and failed marked-line charts are excluded. The
point \(\epsilon=0\) is covered directly by the global-excess theorem.

## Physical support slopes

Every actual deficit is divided by \(\epsilon\). A checked lower
support plane
\(c_0+c_1M+c_2A+c_3U\) with \(c_0+c_1\ge0\) gives the normalized
lower plane
\[
 (c_0+c_1)/e-c_1+c_2\alpha+c_3v .
\]
Planes with negative endpoint intercept are dropped. Zero is always
a valid lower bound for a nonnegative weighted deficit. The code
takes the best retained bound per physical chart and then the weakest
permitted chart, including the native catalogue-complement entry.
It uses the pinned Fano arrays and the original full/half-price
type-17 arrays, packing inequalities, failed-triangle refunds, and
additional marked support planes. The local failure refund is scaled
as an affine term \(b(M-1/2-A)\), which is positive in this parameter
region; its coefficient is added before testing the intercept.
Thus no assertion about continuity of a rounded table at \(\epsilon=0\)
is needed.

The checker also interpolates half and full prices on each flag before
taking the chart minimum. At outside count two, \(H'_2\) conditionally
is at least \(v\) in scaled units, so a higher price can additionally
retain the half-price estimate plus this extra charge. When the
small-price switch is used, the pinned quarter- and three-eighth-price
array for each ordinary two-high chart undergoes exactly the same
scaling. The catalogue-complement lower bound is
\(t(3M-A-17/10)/\epsilon\ge t(13/(10e)-3-\alpha)\).

## Normalized rows

The 23 variables are the five Fano count masses, the four high
and five low integrated Fano deficits, the three count masses on
outside translates of the selected line, and their three high and
three low integrated deficits. All 15 deficit variables are divided
by \(\epsilon\); the eight probability variables are unchanged.
Write \(\bar h,\bar l\) for the normalized high and low one-point
deficit integrals. Their Fano expected totals are \(7\bar h,7\bar l\);
their outside-line expected totals are \(4\bar h,4\bar l\).
The exact identity for the score gives
\[
 (S-5/8)/\epsilon=1/8+(1-3\epsilon)z/2-\bar h-\bar l.
\]
Hence, on the contradiction premise, all normalized nonnegative
deficits have finite caps uniform at zero. The range of the displayed
right side before subtracting deficits gives the caps on each box.

The actual outside count \(j\in\{0,1,2\}\) has
\(\mathbb E(j-1)=4\epsilon z\); call its probabilities \(Q_j\).
To keep the same product \(\epsilon z\) in the objective and the
constraints, the verifier lower-bounds
\[
 7(\bar h+\bar l)+\tfrac{21}{8}\sum_j(j-1)Q_j
 \quad\text{by}\quad 7/8+7z/2 .
\]
On \(z\ge0\) the five-circuit bound
\(\bar h\ge z(1-7\epsilon/2)\) uses the same count identity.
At \(z=0\) it holds by nonnegativity and requires no five-circuit.
The full set of rows in endpoint_model.py uses the archived Fano
factorial moments, high and low rooted deficit moments from ROOTED.md,
the scaled signed local support slopes, and the maximal two-high
line incidences including repeated points; these remain valid under the
uniform divisions. The signed pointwise comparison
\(w\alpha\le2\bar h+\bar l\) can also exclude a box directly.

One essential extra family compares high pairs remaining after
discarding full five-circuit fibers. For \(z>0\) the sparse alternative
is nonaffine. Fix a high five-circuit of minimum total raw deficit.
The pinned five-deficit lemma supplies at least \(|E|-|G|/4\) full
fibers, each of which has five points and pays at least \(1-7\epsilon/2\)
in the sum of its five signed deficits. Discard exactly this many
full fibers. The remaining set has density \(w'=1/4-4\epsilon z>0\),
while the removed normalized integral is at least
\(z(1-7\epsilon/2)\). Every pair of remaining highs still has ordinary
line deficit at least \(A\). Averaging the two high deficits and the
deficit of their sum, whose conditional distribution has point masses
at most \(1/(w'|G|)\), gives
\[
 2\bar h+\bar l\ge \alpha/4+2z-(4\alpha+7)\epsilon z .
\]
At \(z=0\) this is just the ordinary pair bound. In a parameter box
one can replace \(\alpha\) on its right by the lower endpoint because
\(w'>0\). Replace \(\epsilon z\) by \(\sum(j-1)Q_j/4\) before
forming the rational multiplier comparison.

The numerical tree only proves a band once it has no open leaves and
a fresh reconstruction checks every support and every leaf. A partial
tree or a sampled limiting LP value is not a numerical game bound.

## Completed endpoint replay

The tree endpoint_fibers100.json.gz has no open leaves. Its fresh
single-worker replay at \(e=1/100\) regenerated the type-17 profiles,
the extra two-high prices and the Fano tables from the pinned Git
checkpoint, then checked all 612 nodes, including 303 rational
dual leaves and four elementary leaves. This establishes \(S\le5/8\)
over the entire closed interval \(99/100\le M\le1\) in the sparse
alternative. The zero endpoint of the parameter \(\epsilon\) is
covered analytically as described above. The certificate digest is
`2dc7ad0440180e8ab13df59d297273df2f3a8056c759ae3162bd6619e22a4c83`.
The receipt is endpoint_fibers100.json.verified.json and the exact
replay-driver sources are preserved in endpoint100_drivers.zip.

The larger cutoff \(e=1/10\) also passed fresh reconstruction from the
same pinned commit. Its 1,772 nodes contain 882 objective duals,
one strict infeasibility ray and four direct leaves. The verified closed
interval is now \([9/10,1]\). The tree endpoint_fibers10.json.gz has
SHA-256
`165a004fcd101544dba546288f74a247266058b507774641850d24cba0aff303`.
See endpoint_fibers10.json.verified.json and endpoint10_drivers.zip.

With the parameter extensions in ENDPOINT_DOMAIN.md, the larger tree
endpoint_fibers7.json.gz also passed the complete fresh reconstruction,
covering every \(6/7\le M\le1\). Its 4,382 nodes contain 2,181 objective
duals, one strict Farkas exclusion, ten elementary leaves and zero
unresolved boxes. Its SHA-256 is
`c38589af37bc09fce44acaa99306a8196732ee7c1f9b6478ea742dde6e5cf4d1`.
The command from the continuation directory is

~~~sh
python3 sparse_625/endpoint_replay_pin.py sparse_625/endpoint_fibers7.json.gz
~~~

See endpoint_fibers7.json.verified.json and endpoint7_drivers.zip for
source provenance. An attempted joint envelope down to \(M=5/6\)
has unresolved boxes; these do not invalidate the completed narrower
range and do not constitute a physical counterexample.
