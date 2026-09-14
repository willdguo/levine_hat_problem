# LOCAL_STRUCTURE W2 working draft — v1

Status: candidate, incomplete. Created immediately after the allowlisted first read.

Aim: derive complete local score costs of nonzero balanced-cut parity on every catalog-template graph, then identify quantitative compatibility strength or a precise obstruction. Preserve the separate graph-outside-template alternative. Do not recount W1 identities as new output.

Initial proposed method: pair complementary class selections and sum their exact row ranges. A cut with selected affine endpoints has range determined by the coset of the binary evaluation code of its frequency set. Catalog templates have at most six classes, so an exact paper table classified by the balanced-cut parity syndrome is plausible. A useful bound must sum every selection, because a loss on one defect cut can be offset elsewhere.

No new claim has yet been established. No executable mathematical computation, external search, or subagent has been used.

## Early substantive paper lemma (candidate)

For any separated rank-three partition and any selected class set S, its row range R(S) is at most four. Indeed for two rows x,y, only the four nonzero frequencies with a dot (x+y)=1 can change, and at each such frequency the class-selection contribution changes by at most one in absolute value. This covers every cut size and all orientations.

Pairing complementary selections gives A_3=7/2+2^(-C) times the sum of R(S) over one representative from each complementary pair. A balanced four-frequency cut has range 4 for even endpoint parity and 2 for odd parity; an unbalanced four-frequency set has one rank-two triangle and an independent frequency, hence range exactly 3, irrespective of constants. Two distinct frequencies give range 2; an independent triple gives range 3; a dependent triple gives range 2.

On T0,T1,T2, the three nontrivial balanced cuts modulo graph components all have size four. On T3,T4, all seven nontrivial balanced cuts modulo complement have size four. The W1R2 v2 proof makes parity linear on that space, so a nonzero syndrome defects exactly two, respectively four, of these cuts. This permits a complete selection accounting rather than a single-event estimate.

Provisional complete bounds, proved by cut counting and still being checked: nonsharp orientations of T1,T2,T3 have A_3<=77/16; T0 has A_3<=39/8. The table and exact sharpness of these numerical bounds will be frozen in the deliverable after all five templates have been covered.

The named finite certificate source and timeout runner are saved in EVIDENCE/LOCAL_STRUCTURE; root registration has been requested. They have not been executed.
