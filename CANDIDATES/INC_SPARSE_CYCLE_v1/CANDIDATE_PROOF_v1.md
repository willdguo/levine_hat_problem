# Sparse-cycle support bound — `INC-SPARSE-CYCLE-001` v1

Status: **candidate**. Promoted dependencies: none. This proof is self-contained and uses no computation.

Let \(G=(W,E)\), \(\lambda\), \(\kappa\), and \(q\) satisfy the contract and put \(V=\mathbb F_2^4\). Fifteen edges represent at least fourteen unordered pairs, so either the graph is simple or precisely one pair has multiplicity two and every other pair occurs once.

For \(z\ne0\) let \(H_z=\{a:a\cdot z=0\}\). The seven edges with labels in \(H_z\setminus\{0\}\) form a graph \(G_z\) on the whole original vertex set, including locally isolated vertices. Write \(\kappa_z\) for its component count and \(r_z=|W|-\kappa_z\).

The event \(U_z\) that none of these seven edges crosses is exactly constancy of the original bits on each component of \(G_z\). It has \(2^{\kappa_z}\) assignments out of \(2^{|W|}\). Also \(D(e)\subseteq Q_z\) is equivalent to \(U_z\). Therefore the union bound gives
\[
\Pr\bigl(D(e)\subseteq Q_z\text{ for some }z\ne0\bigr)
\leq\sum_{z\ne0}2^{-r_z}. \tag{1}
\]
This includes the zero cut and does not assert independence between events.

The binary cycle space of a graph consists of its even-degree edge subsets under symmetric difference. A graph with \(s\) edges and component count \(k\) on the fixed vertex set \(W\) has cycle dimension \(s-|W|+k\). To see this with parallel edges permitted, choose a spanning forest. Each edge outside it, together with its unique forest path, gives a cycle vector. These vectors are independent because their edges outside the forest are distinct. Eliminating those edges from any even-degree subset leaves an even-degree subset of a forest, which must be empty by leaf deletion. This also proves spanning.

The global cycle space \(Z\) thus has dimension \(\beta=15-q\), with \(0\leq\beta\leq5\). The cycle space of \(G_z\) has dimension \(7-r_z\) and is exactly the subspace of \(Z\) supported on its seven edges.

For nonzero \(t\in Z\), let \(\rho(t)\) be the linear rank of its support's actual frequency labels in \(V\). A single nonloop edge is not an even-degree subset. Two distinct nonzero binary vectors are linearly independent, so \(2\leq\rho(t)\leq4\). A frequency set of rank \(d\) is contained in \(2^{4-d}-1\) hyperplanes \(H_z\), by counting nonzero vectors of its annihilator.

Let \(N_2,N_3\) count nonzero cycle vectors with frequency ranks two and three. Double-counting pairs of a hyperplane and a cycle vector supported in it, including the zero vector, gives
\[
\sum_{z\ne0}2^{7-r_z}=15+3N_2+N_3,
\qquad
\sum_{z\ne0}2^{-r_z}=\frac{15+3N_2+N_3}{128}. \tag{2}
\]
The zero vector contributes fifteen; ranks two, three, and four contribute respectively three, one, and zero containing hyperplanes.

The set \(A\) of frequency-rank-two cycle vectors is sum-free. Indeed, a two-dimensional frequency space has only three nonzero points, so any such vector has a two-edge or three-edge support. Two even-degree edges must be parallel. Three even-degree edges in a loopless graph must form a triangle: no vertex has odd degree, the total degree is six, and hence precisely three incident vertices have degree two. Its frequency labels have rank two exactly when their xor is zero.

There is at most one parallel-pair vector. Two distinct frequency-rank-two triangles have label sets equal to the nonzero points of two different two-dimensional frequency subspaces. Their intersection contains at most one label, since two distinct shared labels would span and identify those subspaces. Their symmetric difference consequently has at least four labels and cannot have frequency rank two.

A graph triangle cannot contain both edges of a parallel pair. If their supports are disjoint, their sum has five labels and cannot have frequency rank two. If they share one edge, their sum has three distinct labels whose xor equals the nonzero xor of the pair labels. Three distinct nonzero binary vectors of rank two have xor zero, so this sum also cannot have frequency rank two. Thus the sum of any two distinct vectors in \(A\) is outside \(A\), as claimed.

For \(\beta\geq1\), a sum-free subset \(A\) of a \(\beta\)-dimensional binary space has size at most \(2^{\beta-1}\). The empty case is immediate. Otherwise choose \(a\in A\). The equal-sized sets \(A\) and \(a+A\) are disjoint: intersection would express an element of \(A\) as a sum of two distinct elements of \(A\), or would put zero in \(A\). Both are impossible. Hence
\[
N_2\leq2^{\beta-1},\qquad N_2+N_3\leq2^\beta-1,
\qquad
3N_2+N_3\leq2^{\beta+1}-1\leq63. \tag{3}
\]
For \(\beta=0\), both counts vanish and the final bound still holds.

Equations (1)--(3) bound the probability of containment in some \(Q_z\) by \(78/128=39/64\). Its complement has probability at least \(25/64\), which is the exact conclusion.

All local probabilities used the original vertices and all cycle vectors were actual global even-degree subsets. The proof permits disconnected graphs, locally disappearing edges and vertices, and the unique doubled pair. It uses no local score hypothesis or endpoint orientation.
