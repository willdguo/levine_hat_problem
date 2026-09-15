# Independent reconstruction working note, version 1

Status: **candidate**. This is an original reconstruction attempt for `BALANCED_MATRIX_BOUND_v1`; it has not seen the candidate argument.

Authorized mathematical inputs actually read: `STATEMENT.md` revision `S-0001`, `CLAIM_CONTRACT_v1.md`, and `PREAUDIT_BRIEF_v2.md`, at the hashes recorded in the eventual input manifest. No promoted dependencies.

The mechanism is to choose independently a uniformly distributed row (R_k\in\{1,\ldots,m\}) for each positive integer coordinate (k). For each column (j), define a sign sequence (Y^{(j)}_k=2M_{R_kj}-1). Every individual sequence has the fair product law by the balance of its column. Use one independent fair sign sequence (X) for all (n) games. After the row sequence is fixed, the equality classes of the (n) selected coordinates (f(Y^{(j)})) form a partition of the labelled columns. The independent coordinates of (X) selected by its distinct classes provide exactly the independent class bits in (A_M). The coordinate chosen by (g(X)) exhibits one of the allowed matrix rows, so its total reward is bounded by the maximum over all rows.

To complete: give the joint product construction and measurability details; prove that every coupled game has the original strategy's success probability; integrate the pointwise row bound; and explicitly treat completion-measurable and almost-everywhere strategy conventions. This route uses no finite approximation and no bound on either strategy's range.
