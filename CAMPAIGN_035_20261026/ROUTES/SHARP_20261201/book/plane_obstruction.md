# One-chart random completions allow the book cap

For the oriented nine-hat book at commit `5e7b1d9b`, let \(q_v\) be the witnessed score at each of its fifteen formal positions, let \(I\) be the interior sum, and set \(w=\mathbb E R_g(Y)\). For every formal line \(P\) (a two-dimensional linear space), fixing \(P\) and choosing a uniform third generator shows
\[
 I\ge \sum_{v\in P\setminus\{0\}}q_v+4w .
\]
Indeed each of the four added positions is a uniform sign word marginally. Similarly \(I\ge q_v+6w\) and \(I\ge7w\) follow by fixing one or zero nonzero generators. These are necessary conditions alongside the fifteen exterior inequalities for a least exterior.

For each of the three inequivalent interior normals, the companion `plane_obstruction.py` constructs a rational feasible point of all these linear inequalities with least exterior \(B=C=727/224\) and \(w=C/8\). The formal score vectors arise from actual mixtures of book decoders. On each of the 512 physical head words a decoder maximizes the fourteen leaf scores, breaks ties by a specified integral linear functional, and finally chooses the smallest maximizing frequency. Average its chart transforms under the subgroup of \(\mathrm{GL}(K)\) preserving the functional \(t\mapsto t\cdot1\). This action fixes \(c\) and has two orbits of sizes three and four on the nonzero leaves of \(K\), partitioned by their functional values. Indeed the subgroup induces all invertible linear maps on the kernel and all translations of its complementary affine plane. The score at each formal position of a class is therefore the integer class score sum divided by \(512\) times the class size. The code checks all exteriors and completions for an explicit rational mixture of at most three such rules. Independent auxiliary hats can approximate the mixture weights if desired.

The certificate concerns this finite relaxation. In particular its \(w\) variable is constrained by the random-completion inequalities. No claim is made that it equals the mean range of any decoder attaining these particular fifteen scores.
