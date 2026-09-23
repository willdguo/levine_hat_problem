# Independent reconstruction — `INC_SIMPLE_SMALL_v1`

Status of every mathematical assertion in this record: **candidate**.

This is a complete argument reconstructed from the exact claim contract and accepted brief. It is not a verdict on the unseen candidate proof. No promoted dependencies are used. The authorized input hashes and the complete access manifest are recorded in `RECON_INPUT_MANIFEST_v1.md`.

## Contract and notation

Let \(G\) be a connected simple graph with \(15\) edges and \(n\in\{7,8,9\}\) vertices. Its edges have distinct labels comprising \(\mathbb F_2^4\setminus\{0\}\). Write \(H_z=\{a\ne0:a\cdot z=0\}\) and \(Q_z=\{a:a\cdot z=1\}\) for nonzero \(z\). Thus \(H_z\) has seven labels and \(Q_z\) has eight. Edge sets and their label sets will be identified only through the given bijection.

Let \(K\subseteq\mathbb F_2^{E(G)}\) be the binary cut space, the image of the map sending a vertex assignment \(\varepsilon\) to \((\varepsilon_u+\varepsilon_v)_{uv\in E(G)}\). Connectedness gives a kernel consisting of the two constant assignments. Consequently \(K\) has \(2^{n-1}\) elements, each occurring with probability \(2^{-(n-1)}\) under the original uniform vertex bits.

Call a cut *covered* when its support is contained in at least one \(Q_z\), and let \(N\) be the number of covered elements of \(K\), including the zero cut. The required probability is

\[
p(G,\ell)=1-\frac{N}{2^{n-1}}.
\]

We will prove the stronger bounds \(N\le39\) for \(n=7\), \(N\le76\) for \(n=8\), and \(N\le162\) for \(n=9\).

## A bound for copies of the complete graph on four vertices

For a connected simple graph \(J\), put \(\beta(J)=|E(J)|-|V(J)|+1\), and let \(k_4(J)\) count its four-vertex complete subgraphs. Define the following integer function on the displayed finite range:

| \(b\) | \(0\) | \(1\) | \(2\) | \(3\) | \(4\) | \(5\) | \(6\) | \(7\) | \(8\) | \(9\) |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| \(F(b)\) | \(0\) | \(0\) | \(0\) | \(1\) | \(1\) | \(2\) | \(5\) | \(5\) | \(6\) | \(9\) |

We claim that every connected simple \(J\) with \(\beta(J)\le9\) satisfies

\[
k_4(J)\le F(\beta(J)).
\]

Here is an induction on the number of vertices, with all the numerical inequalities needed for it specified. The function \(F\) is nondecreasing and is superadditive whenever the sum of the arguments is at most nine. To verify the latter, arguments below three contribute zero and can be discarded using monotonicity. For two arguments that both contribute, the only unordered pairs to check are \((3,3),(3,4),(3,5),(3,6),(4,4),(4,5)\); the sums of their \(F\)-values are respectively \(2,2,3,6,2,3\), bounded by \(F(6),F(7),F(8),F(9),F(8),F(9)\). Three positive-contributing arguments can only all equal three, giving \(3\le F(9)\). This also proves the assertion for any number of arguments.

If \(J\) has a cut vertex \(w\), take the subgraphs induced by \(w\) together with each component of \(J-w\). They are smaller connected graphs, their edge sets partition the edges of \(J\), their cycle ranks sum to \(\beta(J)\), and every four-vertex complete subgraph lies in exactly one of them. The induction hypothesis and the verified superadditivity prove the claim in this case.

A connected graph with at most two vertices has no four-vertex complete subgraph. In the remaining case \(J\) has at least three vertices and no cut vertex. Its minimum degree \(d\) is at least two. It cannot be at least five: then \(|V(J)|\ge6\), and

\[
\beta(J)\ge \frac52|V(J)|-|V(J)|+1
\ge10.
\]

Choose a vertex of minimum degree \(d\in\{2,3,4\}\). Deleting it leaves a connected graph and lowers cycle rank by \(d-1\). At most \(\binom d3\) four-vertex complete subgraphs contain it. Therefore induction gives

\[
k_4(J)\le F(\beta(J)-d+1)+\binom d3.
\]

For \(d=2\), the assertion follows from monotonicity of \(F\). For \(d=3\), minimum degree three forces \(\beta(J)\ge3\). For \(b=3,\ldots,9\), the values of \(F(b-2)+1\) are \(1,1,2,2,3,6,6\), each at most the corresponding \(F(b)\). For \(d=4\), minimum degree four forces at least five vertices and \(\beta(J)\ge6\). For \(b=6,7,8,9\), the values of \(F(b-3)+4\) are \(5,5,6,9\), exactly the corresponding \(F(b)\). This completes the induction.

Applying this result to \(G\), whose cycle rank is \(16-n\), gives

\[
k_4(G)\le
\begin{cases}
9,&n=7,\\
6,&n=8,\\
5,&n=9.
\end{cases}
\]

## Hyperplane subgraphs of rank four

For nonzero \(z\), let \(G_z\) be the spanning subgraph formed by its seven edges labelled in \(H_z\). Write \(c_z\) for its number of connected components, including isolated vertices, and \(r_z=n-c_z\) for its graphic rank.

Every simple graph of graphic rank at most three has at most six edges. Indeed, if its nontrivial components have ranks \(r_1,\ldots,r_s\), then their orders are \(r_i+1\) and their total number of edges is at most \(\sum_i\binom{r_i+1}{2}\le\binom{1+\sum_i r_i}{2}\). Thus \(r_z\ge4\).

If a seven-edge simple graph has rank four, its nontrivial components have one of the following two forms:

1. One connected component on five vertices, with seven edges.
2. A complete graph on four vertices and one separate edge.

To see exhaustiveness, partition its total rank four among the nontrivial components. A single part four gives the first form. Parts three and one allow at most \(\binom42+\binom22=7\) edges and require both components to be complete to reach seven. The remaining partitions \(2+2\), \(2+1+1\), and \(1+1+1+1\) allow at most six, five, and four edges respectively.

Let \(m\) count those \(z\) for which \(r_z=4\), and let \(t\) count the second form among these \(m\) subgraphs. Each first-form subgraph has \(n-5\) isolated vertices and each second-form subgraph has \(n-6\). Also,

\[
t\le k_4(G).
\]

For this last inequality, associate to a second-form subgraph its complete four-vertex component. That component has six distinct nonzero frequency labels. Any six such labels have binary linear span of dimension at least three, since a two-dimensional binary space has only three nonzero elements. If the six labels are contained in some \(H_z\), their span has dimension exactly three and determines that hyperplane uniquely. Distinct second-form hyperplanes therefore cannot be associated to the same four-vertex complete subgraph.

Write \(u\) for the number of vertices of degree one in \(G\), and \(v\) for the number of vertices of degree two. Let \(I\) be the total number of isolated-vertex incidences over all fifteen \(G_z\). A vertex of degree one is isolated in exactly eight such subgraphs. A vertex of degree two is isolated in exactly four: its two incident labels are distinct nonzero vectors, hence linearly independent, and the two equations prescribing dot product one have four solutions. A vertex of degree at least three is isolated in at most two. For the last assertion, the equations prescribe dot product one on at least three distinct nonzero labels. If consistent, those labels must have rank at least three: three distinct nonzero vectors of rank two are the entire nonzero part of a two-dimensional space, and their three prescribed values would contradict the sum relation. A consistent system of rank at least three has at most two solutions in \(\mathbb F_2^4\). Every solution considered here is nonzero.

Consequently

\[
I\le 8u+4v+2(n-u-v)=2n+6u+2v.
\]

Counting only the isolated vertices in the rank-four hyperplanes gives

\[
(n-5)m-t\le I,
\qquad
m\le\frac{2n+6u+2v+t}{n-5}.
\tag{1}
\]

## Counting covered cuts and correcting repeated counts

Let \(K_z\) consist of the cuts supported in \(Q_z\). A vertex assignment yields such a cut exactly when it is constant on each component of \(G_z\). There are \(2^{c_z}\) such assignments and every cut has two preimages, so

\[
|K_z|=2^{c_z-1}=2^{n-r_z-1}.
\]

In particular, if \(r_z=4\) this cardinality is \(2^{n-5}\), and otherwise it is at most \(2^{n-6}\).

The union of the \(K_z\) is the set of covered cuts. Let \(a_1\) and \(a_2\) count the cuts whose supports have sizes one and two respectively. A one-edge support is contained in exactly eight \(Q_z\), whereas a two-edge support is contained in exactly four, by the same linear-equation counts used above. Every other nonzero covered cut is counted at least once. Removing the extra copies of these small cuts from the elementary union bound therefore yields

\[
\begin{aligned}
N
&\le 1+\sum_{z\ne0}(|K_z|-1)-7a_1-3a_2\\
&\le 15\cdot2^{n-6}-14+2^{n-6}m-7a_1-3a_2.
\end{aligned}
\tag{2}
\]

There are at least \(u\) distinct one-edge cuts: the edges incident with leaves. There are at least \(v+\binom u2\) distinct two-edge cuts. Each degree-two vertex supplies the cut separating that vertex from all the others. Each pair of leaves supplies the cut separating those two leaves from all the others. The cuts within each of these two collections are distinct. A collision between the two collections would require a degree-two vertex adjacent to both leaves and to no other vertices; that would make the three vertices a connected component, impossible because \(G\) is connected and \(n\ge7\). No edge joins two leaves for the same connectedness reason. Thus

\[
a_1\ge u,
\qquad
a_2\ge v+\binom u2.
\tag{3}
\]

Combining (1), (2), and (3) gives all the estimates below. Notice that only upper bounds on the union and lower bounds on its explicitly corrected multiplicities have been used.

## The three vertex counts

For \(n=7\), use \(t\le9\). Equations (1)–(3) give

\[
\begin{aligned}
N
&\le16+2m-7u-3v-3\binom u2\\
&\le16+(14+6u+2v+9)-7u-3v-3\binom u2\\
&=39-u-v-3\binom u2\le39.
\end{aligned}
\]

For \(n=8\), use \(t\le6\). They give

\[
\begin{aligned}
N
&\le46+4m-7u-3v-3\binom u2\\
&\le\frac{226}{3}+u-\frac v3-3\binom u2.
\end{aligned}
\]

For every nonnegative integer \(u\), the expression \(u-3\binom u2\) is at most one: its values at zero and one are zero and one, and its successive difference thereafter is \(1-3u<0\). Since \(v\ge0\), we obtain \(N\le229/3\), and integer-valuedness gives \(N\le76\).

For \(n=9\), first suppose that \(G\) contains a four-vertex complete subgraph. Those four vertices all have degree at least three, so \(u+v\le5\). Using \(t\le5\), we get

\[
\begin{aligned}
N
&\le106+8m-7u-3v-3\binom u2\\
&\le152+5u+v-3\binom u2\\
&\le157+4u-3\binom u2\le162.
\end{aligned}
\]

The last inequality follows because \(4u-3\binom u2\) takes values zero, four, and five at \(u=0,1,2\), and its successive difference is \(4-3u<0\) for every \(u\ge2\).

If \(n=9\) and \(G\) has no four-vertex complete subgraph, then \(t=0\). Now use the unconditional \(u+v\le9\):

\[
\begin{aligned}
N
&\le142+5u+v-3\binom u2\\
&\le151+4u-3\binom u2\le156\le162.
\end{aligned}
\]

Finally, converting the counts to the original probabilities gives

\[
\begin{aligned}
n=7:\quad p(G,\ell)&\ge\frac{64-39}{64}=\frac{25}{64}\ge\frac38,\\
n=8:\quad p(G,\ell)&\ge\frac{128-76}{128}=\frac{13}{32}\ge\frac{25}{64},\\
n=9:\quad p(G,\ell)&\ge\frac{256-162}{256}=\frac{47}{128}\ge\frac{93}{256}.
\end{aligned}
\]

This proves all three implications in the exact contract. The argument treats arbitrary bijective edge labellings, includes the empty support as covered, and uses the original vertex-bit distribution. It makes no claim about token scores or the full fixed hat-problem conjecture.
