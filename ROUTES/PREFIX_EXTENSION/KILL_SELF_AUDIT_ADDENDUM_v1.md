# PREFIX_EXTENSION kill self-audit addendum v1

Status: self-audited clarification, 2026-09-11. The substantive `KILL_DELIVERABLE_v1.md` remains immutable at SHA-256 `d79f6ebc93e4aae9a07f6c2f9fde749ba78da1c6b9ec9fe77d761fc104835aaa`.

Section 7's exact-lookahead item allows terminal states to retain an already valid pruning bound while asserting B_h(P)>=L(P). To make this assertion precise, the value retained at any included terminal must be at least L(P): use its exact loss, or the maximum of L(P) and any other valid lower bound. A valid threshold-only bound such as 9/16 must not replace a larger already known L(P) if lookahead monotonicity is asserted. This is a correction to the terminal-value convention, not to the basic prefix lemma or coverage proof.

For a lookahead tree restricted to admissible none-sharp descendants, a permanently completed-sharp state can be omitted from the minimization; if every child is excluded, the feasible extension set is empty and the branch is pruned by infeasibility. Equivalently its infimum can be represented by +infinity, expressly as an empty-domain convention rather than a finite-score claim. On the unrestricted all-separated tree, use SRC-SELECTED's finite score/loss bound instead and retain the maximum with L(P).

All target-domain and source dependencies remain those in the immutable deliverable. No mathematical execution, additional input, route closure, or independent-wave credit occurred during this audit.
