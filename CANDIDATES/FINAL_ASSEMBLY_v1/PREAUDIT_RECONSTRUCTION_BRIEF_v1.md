# Pre-audit reconstruction brief — FINAL-ASSEMBLY-001 version 1

Reconstruct a complete proof of the exact contract reproduced below, using its definitions and the separately supplied exact promoted-dependency statements. There are no strategy hints. This brief supplies no candidate proof or author discussion.

# Exact claim contract — FINAL-ASSEMBLY-001 version 1

Status: **candidate**.

## Objects and conventions

Let \(V=\mathbb F_2^4\), with vector \(a=(a_1,a_2,a_3,a_4)\) encoded by \(a_1+2a_2+4a_3+8a_4\), and let
\[
\Omega_4=(V\setminus\{0\})\times\mathbb F_2.
\]
The thirty labelled tokens are distinct objects. Let \(\mathcal P_4\) be the set of all set partitions of \(\Omega_4\) into nonempty classes. For \(\pi\in\mathcal P_4\), write \(C(\pi)\) for its number of classes and \(c_\pi(a,b)\) for the class containing \((a,b)\). Every class count \(1\le C(\pi)\le30\) is included. Every equality or inequality between token classes is allowed; in particular, no separation, connectivity, local-score or sharpness hypothesis restricts this domain.

Assign one independent fair bit \(e_c\in\{0,1\}\) to each actual class \(c\), shared by all its tokens. For \(x\in V\), define
\[
L_{a,b}(x)=(a\cdot x+b\pmod2)\in\{0,1\},
\]
where the value is interpreted as the integer zero or one, and put
\[
A_4(\pi)=2^{-C(\pi)}\sum_{e\in\{0,1\}^{C(\pi)}}
\max_{x\in V}\sum_{a\in V\setminus\{0\}}\sum_{b\in\mathbb F_2}
 e_{c_\pi(a,b)}L_{a,b}(x).
\]
Every class-bit assignment and all sixteen rows, including zero, are included. The two complementary tokens at a frequency remain distinct even if they lie in the same class. Singleton classes, parallel class edges, loops and arbitrary cross-frequency class identifications are included.

Let \(\mathbb N=\{1,2,\ldots\}\) and \(S=\{-1,1\}^{\mathbb N}\), with the product sigma algebra and fair product probability measure \(\nu\). Let \(X,Y\) be independent random elements of \(S\), each of law \(\nu\). A strategy pair is any pair of measurable functions \(f,g:S\to\mathbb N\). Player 1 selects coordinate \(f(Y)\) of \(X\), and Player 2 selects coordinate \(g(X)\) of \(Y\). Define
\[
V_2=\sup_{f,g}\mathbb P\bigl(X_{f(Y)}=1\text{ and }Y_{g(X)}=1\bigr).
\]
The supremum includes arbitrary measurable strategies, with no bound on coordinate choices and no requirement of dependence on only finitely many input coordinates. Strategies measurable for the completion of \(\nu\), or specified only almost everywhere, are also covered by taking measurable versions.

## Exact contracted result

The claim, denoted \(\mathrm{S1}\), consists exactly of
\[
\forall\pi\in\mathcal P_4,\qquad A_4(\pi)\le\frac{171}{16},
\]
\[
\max_{\pi\in\mathcal P_4}A_4(\pi)=\frac{171}{16},
\]
and
\[
V_2\le\frac{57}{160}.
\]
The required output is a complete proof of these three conclusions on the full stated domains, using the exact definitions and exact promoted theorem premises bound below. The finite maximum is over all partitions of the fixed thirty-token set. No numerical experiment, proper subclass result, unproved implication or candidate dependency is a replacement for a contracted conclusion.

## Exact promoted theorem premises

The accompanying `PROMOTED_DEPENDENCIES_v1.md` states the exact mathematical premises used here, including their complete relevant definitions and scopes. The direct premises are precisely the following eight source theorems at the named versions; their original source-contract identities are fixed below.

| Premise | Status | Exact source contract | SHA256 |
|---|---|---|---|
| `D-CATALOG` | promoted | `CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md` | `1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a` |
| `D-SEEDS` | promoted | `CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md` | `e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c` |
| `D-COMP` | independently audited | `CANDIDATES/COMPONENT_AVERAGING_v1/CLAIM_CONTRACT_v1.md` | `5289efdb4eed18034caebb7b64b253dff59b06107905be06e9bede28095576c8` |
| `D-ATTAIN` | independently audited | `CANDIDATES/ATTAINMENT_v1/CLAIM_CONTRACT_v1.md` | `50d253cd7784156dd3dd011574faeedca964a39c52eb341ac753562954ad88a7` |
| `D-SHARP` | independently audited | `PROOF_WEAK/propositions/P-SELECTED-ONE-001/CLAIM_CONTRACT_v2.md` | `204c995ab0846d23a963f394ea5bf810592f2fd1e651944b29f3fd4ad5b6e191` |
| `D-NONSEP` | independently audited | `PROOF_WEAK/propositions/P-SLE14-001/CLAIM_CONTRACT_v1.md` | `fa89b80d718cf9c0a4401e5c0b031740e8a2838459ecd3a1b13d6d75cb9ee0fd` |
| `D-MATRIX` | promoted | `CANDIDATES/BALANCED_MATRIX_BOUND_v1/CLAIM_CONTRACT_v1.md` | `818977f64bd09c722ca4ce90f3f3ff2bbe87cd08d4ff1960d711d012a906cd8a` |
| `D-LOW` | promoted | `CANDIDATES/ALL_LOW_CONNECTED_v4/CLAIM_CONTRACT_v4.md` | `3eb97fd9d65e898da60d6193bb429edd2b76cdbf548852d98b52b8c0e7923f45` |

These direct theorem statements are the complete promoted-premise interface for this claim. No author preparation, source-proof narrative, audit verdict, prior assembled candidate or additional unpromoted claim is a mathematical premise. This contract specifies no proof strategy and requests no additional mathematical conclusion.
