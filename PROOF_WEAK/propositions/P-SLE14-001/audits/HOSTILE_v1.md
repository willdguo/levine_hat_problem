# Hostile audit — R-WALSH-sle14_v1 — v1

## Exact verdict

**PASS**

No substantive mathematical, quantifier, scope, evidence, completeness, exactness, or fidelity
defect was found in the exact candidate `R-WALSH-sle14_v1`.

This verdict is immutable for the following candidate bytes:

- contract SHA-256:
  `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd`;
- candidate SHA-256:
  `b08a81ec5d0c1a13cb853856ab3d65b86457ecef98410d9e183f0e0cdee97402`;
- promoted-dependency statement SHA-256:
  `966090d8a394b7bb019bb495e1bb710814977f3a82a1c605ef6dfa1237666e48`.

The governing hostile-input manifest had the required SHA-256
`6760544d6bbf0f87d050f573cf14e49050a7658ab0e54d1fd327ed350dac9942`.
Every authorized input matched its listed digest before use. No forbidden campaign file, route
deliverable, reconstruction brief, audit, ledger, transcript, defense, PDF, or unlisted evidence
was inspected.

## Hostile mathematical findings

### Class-incidence identity

Direct expansion of all 30 affine-token contributions confirms the tail/head convention
`t_a=Pi(a,0)`, `h_a=Pi(a,1)`. Loops cancel only from the centered Walsh term; their two raw token
occurrences remain in the activated-count expectation `15`. On either orientation of a crossing
state, the positive Walsh sign is exactly satisfaction of `a dot x=eta_(h_a)`. Complementing the
entire original class-bit cube exchanges minimum and maximum Walsh values. Therefore, over all 16
rows including zero,

`A_4(Pi)=15/2+s/4-E rho`.

The required loss is exactly `(4s-51)/16`. Nonnegativity handles `s<=12` with the strict endpoint
`168/16<171/16`; the boundary requirements are `1/16` at `s=13` and `5/16` at `s=14`.

### The `s=13` case

The two loop labels are distinct; their nonzero sum `r` is a nonloop; addition by `r` pairs the
other 12 nonloops into six pairs. Assuming every additive line is a class triangle forces a six-set
`U` of edges incident with one endpoint of edge `r`. For any two members of `U`, their label sum
must be one of the two loop labels: parallel other endpoints cannot form two different triangle
sides, while distinct other endpoints force a third side incident with neither endpoint of `r`,
contradicting its triangle with `r`. Three members of `U` then force their third pair sum to be
`r`, a contradiction. This covers repeated endpoints and parallel edges.

The resulting nontriangle three-edge graph is bipartite. An all-crossing coloring and its global
complement have opposite three-head parity, so the inconsistent event is nonempty and is cut out by
at most four affine class-bit equations. Its probability is at least `1/16`, including arbitrary
unused global classes. The additive left sides sum to zero and the selected right sides to one, so
`rho>=1` on the event. An independent enumeration of all 87 loopless oriented three-edge endpoint
relations found exactly 8 triangles and 79 nontriangles; the event existed exactly on the latter
and had minimum probability `1/16`.

### Universal seven-edge lemma

The paired-distance minorant was independently re-proved. Triangle inequality supplies
`(|A|-4)_+` because a nonzero simplex-code difference has weight four. Additive three-lines force
the size-three parity correction. For a four-set of nonzero xor, the xor lies in the set and its
deletion is an additive line, supplying the size-four correction. The three support-size cases are
disjoint.

For a loopless endpoint graph, the vertex-to-cut map has rank `r=|V|-c`, every cut has equal
`2^c` preimage multiplicity, and global bit complement pairs the fiber. This gives the exact factor
`2^(r+1)` in

`E rho >= 2^(-r-1) sum_(delta in D) g(supp delta)`.

Every coordinate has support because every edge is a nonloop. Rank zero is impossible; ranks one
through seven are exhausted. This argument is orientation-independent only in the support-certified
branch; the exceptional low-rank branch retains ordered endpoints and evaluates their actual signs.

### The `s=14` case

The unique loop label `p` is avoided by exactly the eight hyperplanes with normal `u` satisfying
`u dot p=1`. Every other nonzero label occurs in exactly four of these planes. Ambient dot-product
restriction realizes all eight functionals on each plane. Every restriction retains its original
surviving global class bits and never merges or rerandomizes them.

For one fixed global state and one global minimizing row, each local optimum is no greater than the
loss of that row restricted to the plane. Summing therefore gives, in the necessary direction,

`sum_(P not containing p) rho_(G[P]) <= 4 rho_G`.

After expectation, correlations among restrictions are irrelevant and the local lemma yields
`E rho_G >= (8/4)(5/32)=5/16`. Hence the boundary score is exactly at most `171/16`.

## Finite certificate audit

The candidate-bound run plan, source, output, and log all matched their required hashes. Source
review confirmed:

- integer-only distance and threshold arithmetic;
- a source-enforced 900-second alarm;
- all `3^7=2,187` signed coefficient vectors;
- unique enumeration of every full-support dimension-five, -six, and -seven binary subspace;
- a bijective 14-ordered-token restricted-growth enumeration, excluding exactly seven loops; and
- exact full-state evaluation whenever the support minorant does not certify the target.

The untouched source rebuilt successfully. To avoid overwriting immutable candidate inputs, the
rerun changed only the single hard-coded output-prefix string; no logic or limit changed. It
finished with exit status zero in 3.207223375 seconds under the 900-second alarm. Its complete output
and log were byte-for-byte identical to the candidate annexes, with SHA-256 values
`0235ce987bbbc72e67e1cc53d91649ee91e80110be396ad11303c8239ae0474f` and
`99cd6c48d6d80dfa1e00c16f5ea127de967a374071203ed846215ef381af29c7`.

A separately written verifier used canonical-set dual-space generation, one-root-per-component cut
normalization, and direct enumeration of every original vertex state and simplex word in exceptional
cases. It independently obtained:

| domain | independent result |
|---|---:|
| ternary signed vectors | 2,187, no minorant failure |
| all two-dimensional dual spaces | 2,667 |
| full-support rank-5 spaces / minimum sum | 2,247 / 12 |
| full-support rank-6 spaces / minimum sum | 120 / 30 |
| full-support rank-7 spaces / minimum sum | 1 / 73 |
| Bell inclusion-exclusion / RGS leaves | 65,766,991 / 65,766,991 |
| rank census 1--7 | 64; 48,608; 1,596,560; 10,790,640; 24,561,488; 21,981,994; 6,787,637 |
| support-certified low-rank cases | 64; 48,608; 1,591,184; 10,786,608 |
| direct exceptional cases | rank 3: 5,376; rank 4: 4,032 |
| direct minima | rank 3: `3/16`; rank 4: `8/32` |
| equality/counterexamples at `5/32` in direct cases | 0 / 0 |

The high-rank expectation bounds are `12/64`, `30/128`, and `73/256`, each strictly above
`5/32`. All counts and first minimum witnesses agree with the candidate output.

## Checklist and scope

Every item AC-001 through AC-157 has an explicit `PASS` or reasoned `N/A` disposition in
`AUDITS/R-WALSH-sle14_v1_hostile_v1_evidence/checklist_dispositions_v1.md`; there are exactly 157
sequential entries and no applicable failure.

The theorem controls precisely all global partitions with `s_Pi<=14`. It deliberately leaves the
all-separated `s=15` layer open. It therefore neither proves the universal finite conjecture nor
implies the infinite-game bound on `V_2`. The candidate states this boundary correctly.

## Evidence binding

The complete hostile evidence manifest is
`AUDITS/R-WALSH-sle14_v1_hostile_v1_evidence/evidence_manifest_v1.md`, SHA-256
`e5c84493fd8ed7ed01ca1c7e6bed8af03972c8dd5b905f0abc07a92f00645d2f`.

Final verdict: **PASS**.
