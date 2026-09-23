# Final freeze readiness — version 1

Status of the assembled mathematical claim: **candidate**. This is a bounded author scope comparison and staging record, not an audit, promotion or final candidate package.

## Exact candidate source now identified

The prospective `D-LOW` source is `CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md`, containing `3645` bytes with SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`. Its status is **candidate**. The root explicitly states that its dependency lemmas are promoted and that this does not promote their application. No application proof or verification record was read here.

The complete mathematical statement of this exact contract covers the required `D-LOW` statement in `FINAL_ASSEMBLY_DRAFT_v5.md`. No replacement mathematical argument or additional conditional assembly draft is needed for scope reasons. The existing proof remains conditional, and its promoted-dependency binding for `D-LOW` remains unresolved until actual promotion authority for an exact version is received.

## Scope comparison

| Required in the assembled proof | Exact candidate-contract coverage |
|---|---|
| The original thirty labelled affine tokens over \(\mathbb F_2^4\) | The domain is every partition of \((V\setminus\{0\})\times\mathbb F_2\) into nonempty original classes. |
| All complementary pairs separated | The contract assumes \(c_\pi(a,0)\ne c_\pi(a,1)\) for every nonzero frequency. |
| Connected original class graph, with parallel edges allowed | The graph has the original classes as vertices and one undirected edge labelled by each frequency; connectivity is assumed, and no extra edge-multiplicity restriction is imposed. |
| Every required class count \(2\le C\le16\) | The contract imposes no additional class-count restriction, so it contains this entire required range. |
| Arbitrary original class sizes, frequency placement and endpoint orientations | Each is explicitly unrestricted beyond the separation and connectivity hypotheses. |
| The original global score and fair-bit law | Each original class has one independent uniform bit; all \(2^C\) assignments and all sixteen rows, including zero, occur in the stated score. |
| All fifteen actual hyperplane restrictions | The hypothesis quantifies over every nonzero \(z\in V\) with \(H_z=\{a:a\cdot z=0\}\). |
| Original local class identities | Restriction intersects original classes and deletes empty intersections, without splitting survivors or merging distinct classes. |
| Every local row and the exact local bit law | The score uses every \(\lambda\in H^*\) and one independent uniform bit per actual surviving class name. |
| Each actual local score at most five | The exact hypothesis is \(A(H_z)\le5\) for every nonzero \(z\). |
| The required conclusion | The exact conclusion is \(A_4(\pi)\le171/16\). |

No additional sharpness, orientation, simplicity, class-count cutoff, frequency-ordering, local-catalogue, fixed-instance or independently selectable-local-data assumption appears in the source theorem. The local-functionals definition is the same one already used by the assembled proof. The mathematical domain and conclusion therefore contain every required application of `D-LOW`. This is an author comparison of statements, not a verification of the candidate theorem.

## Exact eighth theorem statement staged for later inclusion

Current status: **candidate**. Exact source: `CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md`, SHA256 `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45`.

The following is the source's complete theorem statement through its final unrestricted-scope sentence, copied without a proof roadmap or its internal dependency list. It may enter an eight-promoted-theorem bundle only after this exact theorem has actually been promoted.

Let \(V=\mathbb F_2^4\) and \(\Omega=(V\setminus\{0\})\times\mathbb F_2\). Let \(\pi\) be any partition of the thirty labelled tokens in \(\Omega\) into \(C\) nonempty classes, and write \(c_\pi(a,b)\) for the class of \((a,b)\). Assume

\[
c_\pi(a,0)\ne c_\pi(a,1)\qquad(a\in V\setminus\{0\}).
\]

Form the undirected class multigraph whose vertices are the original classes and whose edge labelled \(a\) joins \(c_\pi(a,0)\) to \(c_\pi(a,1)\). Assume this graph is connected.

Give each original class an independent uniform bit \(e_c\in\mathbb F_2\). For every \(x\in V\), define

\[
f_e(x)=\sum_{a\in V\setminus\{0\}}\sum_{b\in\mathbb F_2}
e_{c_\pi(a,b)}\bigl(a\cdot x+b\bmod2\bigr),
\qquad
A_4(\pi)=\mathbb E_e\max_{x\in V}f_e(x).
\]

Each binary value in parentheses is interpreted as the integer zero or one. The expectation includes all \(2^C\) original bit assignments, and the maximum includes all sixteen rows, including zero.

For each nonzero \(z\in V\), let \(H_z=\{a\in V:a\cdot z=0\}\). Restrict each original class by intersection with \((H_z\setminus\{0\})\times\mathbb F_2\), deleting empty intersections without splitting surviving classes or merging different classes. For any such hyperplane \(H\), let \(J_H\) be its surviving class names, and give them independent uniform bits \(\eta_c\in\mathbb F_2\), for \(c\in J_H\). Define its actual restricted score by

\[
A(H)=\mathbb E_\eta\max_{\lambda\in H^*}
\sum_{a\in H\setminus\{0\}}\sum_{b\in\mathbb F_2}
\eta_{c_\pi(a,b)}\bigl(\lambda(a)+b\bmod2\bigr),
\]

where \(H^*\) is the full space of binary linear functionals on \(H\), and the binary values are again interpreted as integers. Every local functional is included. Assume

\[
A(H_z)\leq5\qquad(z\in V\setminus\{0\}).
\]

Then, for every partition satisfying these hypotheses,

\[
A_4(\pi)\leq\frac{171}{16}.
\]

There is no additional restriction on the original class count, class sizes, edge multiplicities, frequency placement, or endpoint orientations.

## Required next inputs and immediate freeze actions

The essential missing input is explicit promotion authority for an exact connected-all-low theorem version: its actual contract path and hash, its current status and the record binding that version to completed verification. If that authority names the contract hashed above, this scope comparison needs no mathematical change. If it names different bytes or a different version, compare the actual replacement contract before binding it; do not carry the present comparison across a change silently.

On receipt of valid promotion authority, the root can follow `FINAL_FREEZE_PLAN_v1.md` immediately: create a new immutable eight-theorem statement bundle from `FINAL_DEPENDENCY_STATEMENTS_DRAFT_v2.md`, retain its existing seven exact premises, and add the exact newly promoted statement. Create the final candidate proof from `FINAL_ASSEMBLY_DRAFT_v5.md` by binding `D-LOW` and consistently replacing the pending-premise notices and conditional applications. The complete reader-facing proof already contains the mathematical application checks and needs no new theorem-strength compatibility premise.

The final claim contract must remain theorem-only for precisely \(\mathrm{S1}\): the universal upper bound, matching finite optimum and measurable-game consequence. The reconstruction brief must have no hints. Keep this author record, earlier assembly drafts, the freeze plan, source-exposure history and internal dependency names from the connected-all-low contract outside the blind contract and brief. Freeze exact package and role-input manifests, using the root's current fixed-statement and checklist identities, and run the full final cadence. Actual final promotion is a later event than package freeze.

No final `CANDIDATES/` package, claim contract, reconstruction brief or promoted dependency bundle is created by this readiness record. The current conditional proof and every older artifact remain unchanged.

## Concise actual-input and serialization record

The inherited author exposure and seven exact established bindings are recorded in `ROUTES/PREFIX_EXTENSION/FINAL_AUTHOR_MANIFEST_DRAFT_v5.md`, SHA256 `90227bdb24e3787e4b8db2cfd0cbcded8355e76e635a9e503e11948304454e0d`. The relevant existing own proof is `ROUTES/PREFIX_EXTENSION/FINAL_ASSEMBLY_DRAFT_v5.md`, SHA256 `1ed0d9eb78153f68455087b8d48740b89d4d5dfcc97725a0ea4f96bbbb83f253`; its operational plan is `ROUTES/PREFIX_EXTENSION/FINAL_FREEZE_PLAN_v1.md`, SHA256 `df1917e45d51957c1f1a598d54e92a1ee5df43b0dd54ddeb68aa96dd0e30d3d6`. The current seven-theorem bundle is `ROUTES/PREFIX_EXTENSION/FINAL_DEPENDENCY_STATEMENTS_DRAFT_v2.md`, SHA256 `119faea0b2bc7181ef22351370a278c189a9bf18d4e4a0ff8dddddccd5a11e7c`.

The root's fifth bounded assignment and the complete new candidate contract named above are the only new substantive inputs to this continuation. The entire new contract was displayed, including its list of six promoted dependencies and its dependency-bundle reference; no referenced file was opened and no content from those dependencies was inferred. The source's hash was observed directly and matches the assigned identity. All comparisons use the existing author context and the exact source statement, with no child, inventory, web search, mathematical computation, proof read, audit read or cross-agent input.

This readiness record is created exclusively and its complete serialized bytes are inspected after writing. Byte counts and hashes are administrative identity checks. No verification credit or claim-status advance is earned by this author preparation.
