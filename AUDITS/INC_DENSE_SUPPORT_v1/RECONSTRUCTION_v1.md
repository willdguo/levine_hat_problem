# Independent reconstruction — version 1

Claim identifier: `INC-DENSE-SUPPORT-001`, version `1`.

Status: **candidate**. This is a complete proof-blind analytic reconstruction of the exact claim contract, not a verdict on a candidate proof. There are no promoted dependencies. No outside-family audit has run.

## Bound inputs and scope

The only mathematical inputs read were:

- `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- `CANDIDATES/INC_DENSE_SUPPORT_v1/CLAIM_CONTRACT_v1.md`, SHA256 `3aaae8476c988fd4566c7b914bf20392f8d024e5bbbe49bc680996dc40bdea90`.
- `CANDIDATES/INC_DENSE_SUPPORT_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `d59f2780d15dd34f458e440d282685865efcfe1738bcca0681480ab77d319f43`.

The proof below establishes the probability inequality in the contract for every specified connected loopless graph, every multiplicity pattern, and every bijective labeling. It does not assert that this auxiliary claim resolves the campaign's target theorem.

## Statement and notation

Let \(G\) be a finite connected loopless multigraph on \(U\), with exactly fifteen edges bijectively labeled by \(V\setminus\{0\}\), where \(V=\mathbb F_2^4\). Let \(C=|U|\), and let \(m\) be the number of distinct unordered endpoint pairs. Write \(\mathcal P\) for this set of endpoint pairs. For \(p=\{i,j\}\in\mathcal P\), define the nonzero linear form

\[
t_p(e)=e_i+e_j\qquad(e\in\mathbb F_2^U).
\]

The forms for distinct endpoint pairs are distinct. If the edge with label \(a\) has endpoint pair \(p(a)\), its cut indicator is \(t_{p(a)}(e)\). Thus

\[
D_e=\{a:t_{p(a)}(e)=1\},\qquad Q_z=\{a\in V\setminus\{0\}:a\cdot z=1\}.
\]

Call a cut *good* if \(D_e\subseteq Q_z\) for some nonzero \(z\in V\), and *bad* otherwise. The empty cut is good. Every \(Q_z\) has exactly eight elements: a nonzero linear functional on \(\mathbb F_2^4\) takes the value one on eight vectors, none of which is zero. In particular, any cut of cardinality greater than eight is bad.

We prove

\[
(m\leq13\ \text{or}\ C\leq6)\quad\Longrightarrow\quad \Pr_e(e\text{ is bad})\geq\frac38.
\]

## 1. Triangle events

If three distinct labels \(a,b,c\) satisfy \(a+b+c=0\), any cut containing all three is bad. Indeed, a witness \(z\) for goodness would give

\[
0=(a+b+c)\cdot z=1+1+1=1
\]

in \(\mathbb F_2\), a contradiction.

For distinct labels \(a,b\) on the same endpoint pair \(p\), put \(c=a+b\). This is a third distinct nonzero label, so it labels another edge. Set \(q=p(c)\). The event

\[
B_{p,q}=\{e:t_p(e)=t_q(e)=1\}
\]

is therefore contained in the bad cuts. When \(p=q\), this event has probability \(1/2\). When \(p\ne q\), the two forms are distinct nonzero binary linear forms and hence linearly independent, so the event has probability \(1/4\).

We also need the following elementary union bound for these particular events. If \(p\ne q\), \(r\ne s\), and the unordered pairs of forms \(\{t_p,t_q\}\) and \(\{t_r,t_s\}\) are distinct, then

\[
\Pr(B_{p,q}\cup B_{r,s})\geq\frac38.
\]

To see this, if all the forms in the two pairs span a space of dimension at least three, their simultaneous evaluation at one either is inconsistent or has probability at most \(1/8\). The union then has probability at least \(1/4+1/4-1/8=3/8\). If their span has dimension two, that space has exactly three nonzero forms. The two distinct pairs together contain all three, whose sum is zero, so they cannot all evaluate to one. The events are then disjoint, and the union has probability \(1/2\). This argument uses the original uniform vertex bits directly.

## 2. At most thirteen endpoint pairs

Assume \(m\leq13\). For each endpoint pair \(p\), let

\[
S_p=\{a:p(a)=p\}.
\]

These nonempty sets partition the fifteen labels, and

\[
\sum_{p\in\mathcal P}(|S_p|-1)=15-m\geq2.
\]

Consider all triangle events obtained from all choices of two distinct labels in a common \(S_p\). If one has equal endpoint pairs, its probability \(1/2\) proves the result. If two have different unordered endpoint-pair pairs, the union bound in Section 1 proves the result. It remains to show that the sole alternative is impossible.

Suppose, then, that every such event has the same unordered pair \(\{p,q\}\), where \(p\ne q\). Any set \(S_r\) containing at least two labels produces an event whose pair includes \(r\), so only \(S_p\) and \(S_q\) can contain at least two labels. Moreover,

\[
a,b\in S_p,\ a\ne b\quad\Longrightarrow\quad a+b\in S_q,
\]

and, with the roles reversed,

\[
c,d\in S_q,\ c\ne d\quad\Longrightarrow\quad c+d\in S_p.
\]

Neither set can have three elements. For example, if \(a,b,c\) are distinct elements of \(S_p\), the three distinct labels \(a+b,a+c,b+c\) lie in \(S_q\). The second implication then places

\[
(a+b)+(a+c)=b+c
\]

in \(S_p\), contradicting the disjointness of \(S_p\) and \(S_q\). The argument for \(S_q\) is identical.

Consequently both sets have at most two elements. The total multiplicity excess of at least two forces both to have exactly two. Write \(S_p=\{a,b\}\) and \(S_q=\{a+b,d\}\), with \(d\ne a+b\). The second implication says that \(a+b+d\) is either \(a\) or \(b\). Thus \(d\) is respectively \(b\) or \(a\), again contradicting disjointness. The alternative is impossible, completing this case.

## 3. Reduction of the remaining small-vertex case

It remains to suppose \(C\leq6\) and \(m\geq14\). A loopless graph on \(C\) vertices has at most \(\binom C2\) distinct endpoint pairs. Therefore \(C=6\), and \(m\) is either fourteen or fifteen.

For six vertices, each cut is represented by a vertex subset \(T\) and its complement. There are thirty-two complementary pairs of subsets, each of probability \(1/32\) under the original independent vertex bits. They consist of one empty cut, six singleton cuts, fifteen two-vertex cuts, and ten balanced three-versus-three cuts. In the graphs considered below the graph is connected, so these complementary pairs are also distinct cut words.

When \(m=15\), the graph is exactly \(K_6\). When \(m=14\), the graph is \(K_6\) with one endpoint pair \(r\) missing and one different endpoint pair \(p\) duplicated. This follows because its fourteen represented pairs use fifteen edges in total, so exactly one represented pair has multiplicity two.

## 4. The complete graph on six vertices

Identify edge subsets with words in \(\mathbb F_2^{15}\), using the given frequency labels for coordinates. Let \(\mathcal B\) denote the cut space of \(K_6\), and let \(\mathcal E\) be its subspace of cuts represented by even-cardinality vertex subsets. Since the all-ones vertex vector has even weight, parity is well defined modulo complementary subsets. The cut map has kernel consisting of the zero and all-ones vectors. It follows that \(\mathcal B\) has dimension five and \(\mathcal E\) has dimension four.

Every nonzero word of \(\mathcal E\) comes from a two-vertex or four-vertex subset, and its support has cardinality \(2\cdot4=8\). Define also the frequency evaluation subspace

\[
\mathcal S=\{q_z:z\in V\},\qquad q_z(a)=a\cdot z.
\]

The map \(z\mapsto q_z\) is injective, since all nonzero frequency vectors occur as coordinates. Thus \(\mathcal S\) has dimension four, and its fifteen nonzero words are exactly the indicator words of the sets \(Q_z\).

A nonzero even cut is good precisely when its word belongs to \(\mathcal E\cap\mathcal S\): containment of its eight-element support in an eight-element \(Q_z\) must be equality. If \(\dim(\mathcal E\cap\mathcal S)\leq3\), at most seven of the fifteen nonzero even cuts are good. Hence at least eight even cuts are bad. The ten balanced cuts each have nine edges and are also bad. This already exceeds the twelve bad cuts required.

Otherwise \(\mathcal E=\mathcal S\). Let \(d\) be a singleton cut word. It has support of size five. If it were good, its support would be contained in some \(Q_z\), so \(d+q_z\) would have weight \(8-5=3\). But \(q_z\in\mathcal E\), and therefore \(d+q_z\) belongs to the odd-parity coset \(d+\mathcal E\) of graph cuts. Every cut in this coset is represented by an odd-cardinality vertex subset, so its weight is either \(1\cdot5=5\) or \(3\cdot3=9\). Weight three is impossible. All six singleton cuts are consequently bad. Together with the ten balanced cuts, there are at least sixteen bad cuts, again sufficient.

## 5. One missing pair and one duplicated pair

Now the graph is \(K_6-r+p\), where \(r\ne p\), and the notation means deletion of the edge at \(r\) and addition of a second edge at \(p\). For a vertex subset \(T\), let \(\chi_p(T)\) and \(\chi_r(T)\) indicate whether the corresponding pair crosses its cut. Its number of labeled cut edges is

\[
|D_T|=|T|(6-|T|)+\chi_p(T)-\chi_r(T).
\]

### 5.1. Disjoint missing and duplicated pairs

Name the vertices so that \(p=\{1,2\}\) and \(r=\{3,4\}\). The four two-vertex subsets

\[
\{1,5\},\ \{1,6\},\ \{2,5\},\ \{2,6\}
\]

all have \(\chi_p=1\), \(\chi_r=0\), and thus nine cut edges. They give four bad cuts.

Among balanced cuts, the only ones with at most eight edges have \(\chi_p=0\), \(\chi_r=1\). Choose the representative side containing vertices one and two. It must have third vertex either three or four; these are exactly two balanced cuts. Each of the other eight balanced cuts has at least nine edges and is bad. The four two-vertex and eight balanced cuts are distinct, giving the required twelve.

### 5.2. Adjacent missing and duplicated pairs

Name the vertices so that \(p=\{1,2\}\) and \(r=\{1,3\}\). The four two-vertex subsets

\[
\{1,3\},\ \{2,4\},\ \{2,5\},\ \{2,6\}
\]

have nine cut edges and are bad. A balanced cut can have at most eight edges only if \(\chi_p=0\), \(\chi_r=1\). Its unique side containing vertices one and two is then \(\{1,2,k\}\), with \(k\in\{4,5,6\}\). Thus exactly three balanced cuts have this possibility, and the other seven balanced cuts are bad. We have obtained eleven distinct bad cuts, all with cardinality greater than eight.

Let \(a,b\) be the two distinct labels at the duplicated pair \(p\). The label \(c=a+b\) is distinct from both, and has some endpoint pair \(h\). Since \(p\) has exactly two labels, \(h\ne p\). We exhibit one more cut of cardinality at most eight that crosses both \(p\) and \(h\). It then contains \(a,b,c\), so it is bad by Section 1, and it is distinct from the eleven already counted.

If \(h\) shares an endpoint with \(p\), take the singleton cut at a common endpoint. It crosses both pairs, and its cardinality is at most six, because every vertex degree in this graph is at most six.

If \(h\) is disjoint from \(p\), both its endpoints lie in \(\{3,4,5,6\}\). If \(h=\{3,k\}\) for some \(k\in\{4,5,6\}\), take \(T=\{2,3\}\). This cut crosses \(p\), \(r\), and \(h\), so it has exactly eight edges. Otherwise \(h=\{k,\ell\}\) with distinct \(k,\ell\in\{4,5,6\}\). Take \(T=\{1,k\}\); this again crosses \(p\), \(r\), and \(h\), and has exactly eight edges. These cases exhaust all possible \(h\).

There are therefore at least twelve bad cuts in the adjacent case as well.

## Conclusion and dependencies

Section 2 proves the bound whenever \(m\leq13\), directly with the original vertex-bit probability. If \(C\leq6\) and that case does not apply, Sections 3–5 prove there are at least twelve bad complementary vertex assignments among thirty-two equally probable assignments. Hence, throughout the exact contract's domain,

\[
\Pr_e\bigl(\forall z\in V\setminus\{0\},\ D_e\nsubseteq Q_z\bigr)\geq\frac{12}{32}=\frac38.
\]

All ingredients are proved above using elementary binary linear algebra and explicitly counted cut types. There are no external mathematical premises, promoted dependencies, finite-search certificates, or unproved compatibility assumptions. The proof uses the brief's three definition-only mechanisms: frequency triangles, affine evaluation events on original vertex bits, and even-cardinality graph cuts.

This reconstruction and all of its mathematical claims remain **candidate** pending the prescribed verification steps.
