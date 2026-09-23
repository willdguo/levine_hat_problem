# Leakage check — `INC-CLIQUE-PROBABILITY-001`, candidate version 1

Verdict: **PASS** for the reconstruction-input leakage boundary only. This record does not audit mathematical correctness, confer verifier-backed status, or promote any claim.

## Exact bound inputs

- Fixed statement: `STATEMENT.md`, revision `S-0001`, SHA256 `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020`.
- Candidate: `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CANDIDATE_PROOF_v1.md`, SHA256 `012f7a44d8402201d55f7d22b7b27ceccf04f104313437ffcb8aece16ed1cb06`.
- Contract: `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/CLAIM_CONTRACT_v1.md`, SHA256 `d8e13c0d5316e4ac96a85ee460c2631b77d647aff134787ae35ce29a503cc49f`.
- Brief: `CANDIDATES/INC_CLIQUE_PROBABILITY_v1/PREAUDIT_BRIEF_v1.md`, SHA256 `d9b68517aa1a0fb6b434f11b471ef0bb10161df07a488b99f7801ae8e9d40ce1`.

All four files were read in full, and every computed SHA256 matched the assigned value. The complete actual-input record is `LEAKAGE_INPUT_MANIFEST_v1.md`.

## Contract boundary and theorem identity

The contract states a universally quantified theorem for finite connected simple graphs with \(|E|=15\), \(C\in\{7,8,9\}\), and an arbitrary bijective labeling by \(\mathbb F_2^4\setminus\{0\}\). Its definitions of \(K\), the original independent uniform vertex bits, \(D_\varepsilon\), \(Q_z\), and the probability agree with the candidate theorem.

Its required outputs are exactly the candidate theorem's three bounds:
\[
C=7:\quad p(G,\ell)\ge\frac{41-K}{64},\qquad
C=8:\quad p(G,\ell)\ge\frac{59-K}{128},\qquad
C=9:\quad p(G,\ell)\ge\frac{120-2K}{256}.
\]
The empty-support convention, absence of an extra hypothesis on \(K\), and interpretation of a nonpositive right-hand side also match. The exclusion of an extremal bound on \(K\), altered-graph conclusions, and a resolution of the fixed target merely delimits required outputs.

The contract contains no intermediate counting identity, overlap bound, component classification, injection assertion, or sequence of proof steps. Its displayed alternatives are the exact theorem's final conclusions indexed by the permitted vertex counts; they do not add a reconstruction roadmap. Promoted dependencies are explicitly absent.

## Brief boundary

The brief has exactly three numbered, one-sentence hints. Each gives only a definition:

1. The edge-boundary meaning of singleton and two-vertex cuts.
2. The meaning of components in the graph restricted by a binary functional's kernel, retaining isolated vertices.
3. The meaning of a four-clique.

These definitions identify admissible mathematical objects without asserting any intermediate lemma. In particular, the brief does not give the candidate's cut multiplicities, overlap-charging inequalities, seven-edge component classification, injection into four-cliques, or numerical residual bounds. It supplies no equation, calculation, witness value, ordered derivation, or proof case split.

The brief's introductory paragraph requests the exact contract theorem on the same original graph, labeling, and probability space and lists authorized reconstruction inputs. It adds no mathematical mechanism or hidden premise. Apart from the expressly permitted identification of definitions and the theorem contract, there is no quotation or paraphrase of proof content from the candidate.

## Disposition

The exact `PREAUDIT_BRIEF_v1.md` and `CLAIM_CONTRACT_v1.md` pass the assigned leakage gate for `CANDIDATE_PROOF_v1.md`. This verdict authorizes no change of claim or dependency bundle. A later mathematical edit to any bound candidate, contract, or brief requires a new version and its own check.
