# Third far-wing target

The experiment tests $S\le201/320=0.628125$ when at least one physical maximum is at least $114/125$. Under a hypothetical $S>201/320$, the published sparse bound $313/500$ and the crossed-plane lemma provide the containing exterior at density $p>1/2$. The signed far-wing lemma gives $S\le5/8+(1-M)/16\le201/320$ at $M\ge19/20$. The numerical interval is $[114/125,19/20]$.

The 276 main-branch cells extend up to $0.944$. Their twelve endpoint density spans are copied onto $[0.944,0.9456]$, $[0.9456,0.9478]$ and $[0.9478,0.95]$. The archive's geometry verifier checks the resulting cover of 312 closed cells. No previous numerical conclusion is assumed at the lower premise.

For a target $t$, sparse thinning excludes $p\le1/2+4(t-313/500)$ and the paid upper bound excludes $p\ge17/4-m-4t$, where $m$ is the lower coefficient endpoint. Under $S>t>5/8$, on a slab contained in $[114/125,139/150]$ or in $[118/125,1]$ the quarter-refund argument in `../PAID_REFUND.md` also excludes $p\ge27/4-m-8t$. The interval check is applied to the whole cell. All geometry checks retain endpoints. At the current threshold the sparse cutoff is $1017/2000$.

The source objects and hashes, the main-branch dual bank and the sixteen accepted duals from the preceding $1571/2500$ proof are checked in `model.py`. These old vectors are only optimization candidates. Their integer bounds must be recomputed on the actual interval at the new signed premise. The common matrix builder is imported read-only from `../stronger/far_model.py`, with a verified digest and with its target set to $201/320$ before any systems are built. No third-stage outputs are written to the earlier proof directory.

Run `python3 -B scan.py /path/to/verified/profiles.pkl` for the first exact, single-worker pass. The optional pickle must match the previously regenerated, pinned profile hash; omitting its path rebuilds from the source. Every original or copied geometric cell gets an atomic receipt including exact failed residuals. An interval is certified only if its whole surviving density range is covered at this target. Runtime logs, exact failures, repair attempts and terminal coverage belong to this directory alone.

## Repair and independent replay

The first pass found 212 analytically covered cells, 46 cells covered by existing duals after a fresh calculation at $201/320$, and 54 remaining roots. The serial repair uses the candidate vectors from main, the preceding far-wing stage, and the closest previously tried parent box. These are all checked against the reconstructed linear system before use. Any new or inherited dual used in the accepted proof is identified by its source key or by an exact digest.

For mode 36, the additional constraints in the search are the three local and 36 cross-group inequalities in `../../matched/CONDITIONAL_CUTS.md`, with the physical proof in `../../matched/PROOF.md`. For mode 25 we add just the common paid high-deficit inequality. Conditional on an inner kernel bin, each of the four exterior positions has uniform marginal on the exterior. Write $A_j$ for the expected total signed high deficit on configurations of high count $j$, $P_j$ for their masses, and $\delta=(1-M)/2$. The physical bound on the raw high mass plus $(1-p)\delta$ is $5/8$. Signed high scores are at most their raw scores. It follows that
$$
 \sum_j A_j\ \ge\ 4\{pM+(1-p)\delta-5/8\}
 =\sum_j P_j\left(jM+(4-j)(1-M)/2-5/2\right).
$$
The right-hand equality uses $\sum_j jP_j=4p$. In each summand the coefficient is replaced with its smaller value at the two coefficient endpoints. This gives the appended linear inequality on the whole rectangle, with the same integer rounding as the native rows.

The search can optimize an ordinary or augmented native LP. A solve at fixed linking prices and a complete LP solve are only discovery procedures. Successful duals use integer or rational certification against the full rows. Inadequate boxes are subdivided first in density and then alternately in coefficient and density, with both children closed. All positive and failed cells are durable under `search/`. A saved numerical upper above the target is only a failed comparison. The raw floating-point solver objective is never used as an accepted inequality.

Run `python3 -B search.py /path/to/verified/profiles.pkl` for the serial repair for the first serial repair. Its accepted bounds are reused by the lexicographic repair and its complete replay below.

## Stronger additive-count rows

The first single-worker repair was deliberately interrupted after retaining its completed root receipts. The next run, `lexrun.py`, reuses every earlier accepted leaf by checking its certificate with zero multipliers on the ten new global rows. Every failed parent dual remains a warm candidate for a new solve. The earlier search's receipts are preserved, and the new combined-system receipts have a different input identity under `lex_search/`.

The ten global inequalities come from `../../dual_search/LEX_COUNTS.md` and its pinned `lex_counts.py`. They bound all-four occupancy and the rooted three-point occupancies of a sampled affine square via compression to a binary initial segment. These are unconditioned moment inequalities. They are appended to the global matrix only, retaining all existing columns and inner-group constraints. A small master for discovering linking/cross prices can propose new integer multipliers, but the original native residual checker on the entire augmented matrix determines acceptance.

Run `python3 -B replay.py /path/to/verified/profiles.pkl` to search serially. A successful search conducts a new serial replay of the complete cover and writes `verified.json`. To rerun the terminal verification with no discovery after all leaves have passed, use `python3 -B replay.py /path/to/verified/profiles.pkl --fresh`. The dated input digests in the driver preserve the precise versions of the additive inequalities and the optional discovery routines.

The initial lex search covered all 54 failed roots with 74 accepted leaves. Its first acceptance attempt stopped before replaying any leaves because Python found the old stage’s same-named scan module first. `replay.py` explicitly loads this stage’s `scan.py` and then invokes the unchanged pinned search/check driver. This correction changes the entry point only; no numerical system, certificate, or recorded search identity changed.
