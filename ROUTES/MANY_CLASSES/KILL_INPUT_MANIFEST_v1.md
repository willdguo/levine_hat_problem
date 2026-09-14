# Preparatory many-class adversarial input manifest v1

Worker: fresh preparatory adversarial worker `kill_many_classes`.

Status: administrative record; mathematical statements below are at most self-audited.

The complete external input set read before any argument is:

1. `STATEMENT.md` (S-0001).
2. `ROUTES/MANY_CLASSES/KILL_BRIEF_v1.md`.
3. `ROUTES/MANY_CLASSES/BASELINE_AUDIT_AC0001.md` (AC-0001).
4. `ROUTES/MANY_CLASSES/BASELINE_FAILED_F0001.md` (F-0001).
5. `ROUTES/MANY_CLASSES/BASELINE_PROVED_P0001.md` (P-0001).

SHA-256 input identities (administrative hashing only):

| Input | SHA-256 |
| --- | --- |
| `STATEMENT.md` | `e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020` |
| `KILL_BRIEF_v1.md` | `1f29aceb0d61082eb009e9c5054e7a8c7e9c1fbccaf19e6a8c3fd009514004f2` |
| `BASELINE_AUDIT_AC0001.md` | `74d5cd5f4fa40855e0825a07399af7a7bb8b2122a7f6b52b377296645500ee79` |
| `BASELINE_FAILED_F0001.md` | `f247c09a7c6d0a988d746e752a7762092a947590cf5dd1e1f5e10f3635105911` |
| `BASELINE_PROVED_P0001.md` | `f9b4e05f3e791535c36de88c77a647787a2ca2338c87f497b262ac7fb2dccc6a` |

No other routes, current registries, sources, web pages, or other live workers' mathematical content were read. No children were spawned. Mathematical work is proof-only; tool use is confined to administrative file reading, writing, and hashing. A root assignment message supplied procedural instructions, including the declaration that its novelty check found no close prior many-class route; it supplied no mathematical results beyond the brief.

## Early argument, recorded before the first verdict

For a proposed split of one class into two nonempty token sets with row contributions u(x),v(x), fix all other bits and denote their contribution by z(x). The split-minus-merged conditional expected score equals

    [max_x(z+u) + max_x(z+v) - max_x z - max_x(z+u+v)] / 4.

The sign is not supplied by convexity of the maximum: the four evaluations are at two incomparable intermediate vectors and their two endpoints. A monotonicity claim therefore needs structure beyond convexity. The smallest test is d=1: merging the two complementary tokens gives score 1/2; splitting gives 3/4. Thus universal score decrease under splitting fails for arbitrary partitions. This example is not an all-separated-to-all-separated refinement and does not refute either the C>=10 proposal or S-0001.

The next exact proof-only test will retain all separation and preferably the none-sharp condition, to avoid treating this smallest unrestricted example as an admissible-subcase counterexample.
