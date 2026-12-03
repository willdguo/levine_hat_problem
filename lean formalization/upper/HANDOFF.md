# Continuing the Lean upper-bound proof

The goal is `Levine.UnrestrictedUpperBound`. It says that two players using any almost-everywhere measurable rules on independent infinite stacks of fair hats win with probability at most $7/20$. Lean proves the reduction to finite cases. The unfinished work is to supply two inputs to that reduction. [Game and statement](Levine/Game.lean) · [Reduction](Levine/UpperProgress.lean)

## Build the starting point

With Git and Elan installed, run the following in a new directory. The sparse checkout downloads the upper-bound project. Its toolchain and mathlib version are pinned.

```sh
git clone --filter=blob:none --sparse --depth 1 --branch codex/lean-upper-handoff https://github.com/willdguo/levine_hat_problem.git
cd levine_hat_problem
git sparse-checkout set 'lean formalization/upper'
cd 'lean formalization/upper'
lake exe cache get
lake build Levine/UpperProgress.lean Levine/BookPairProgress/CurrentSeatingProof.lean
```

The first target proves the reduction. The second supplies its seating input for all twelve remaining seatings. Once the graph and pricing inputs are available, the final proof has this form.

```lean
import Levine.UpperProgress
import Levine.BookPairProgress.CurrentSeatingProof

open Levine in
example (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.currentDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) :
    UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_current_cases graphs BookPair.Verified.all_current_seats prices
```

## Where to resume

**Physical graphs.** For each surviving archive row in ranks 3 through 7, prove `Checked` for every physical realization. The remaining rows are counted by rank in `CurrentGraphCounts`. For rank-six row 251, `chart_pages` identifies five triangles sharing a physical edge. [Exact graph hypothesis](Levine/PhysicalRemainder.lean) · [Row counts](Levine/CurrentGraphCounts.lean) · [Rank-six row 251](Levine/RankSixSigned/ChartPages.lean)

One reproducible failure in the rank-seven draft is at line 15 of `Core15MoveL03R00.lean`. Lean cannot infer the numeral instances for `Fin (layout 3).count` in the proposed vertex permutation. Reproduce it with `lake build Levine/RankSevenData/Core15MoveL03R00.lean`. The placement theorem records the order of both endpoints of each edge, including when an orientation is reversed. [Rank-seven placement](Levine/RankSevenCorePlacement.lean) · [Failing draft](Levine/RankSevenData/Core15MoveL03R00.lean#L15)

**Regular-book prices.** The reduction already covers every catalogue entry outside the 86 distinct indices in `currentDiagrams`. The draft `BookPairProgress/Complete.lean` assembles candidate certificates for the remainder. Start with `lake build Levine/BookPairProgress/Complete.lean` to check those dependencies. A successful build would supply the pricing input above as `fun j _ => BookPair.Verified.all_regular_diagrams j`. The full pricing target still needs verification. [List and existing coverage](Levine/BookPairProgress/CurrentCases.lean) · [Draft assembly](Levine/BookPairProgress/Complete.lean)

The book-certificate scripts are in `tools/books`. From this directory, `python3 -B tools/books/ledger.py 1` reads the tracked Lean data and prints the ticket counts for diagram 1. The generators write Lean source files. Use Lake to verify the resulting proofs. The original computational supplement includes the census data and book prices. [Scripts](tools/books) · [Graph census](../../CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/RELEASE_SHARP_BUILD/contributions/census) · [Book prices](../../CAMPAIGN_035_20261026/ROUTES/SHARP_20261201/RELEASE_SHARP_BUILD/contributions/books)

## What was checked for this handoff

The branch adds 2,297 Lean sources to the upper-bound project on top of [the main-branch seating proof](https://github.com/willdguo/levine_hat_problem/commit/ff6695017a1df72fe1ed3e7b68f41ea97cc57b5d). Every local `Levine` import resolves to a source file. Lean 4.24.0 rechecked the following five modules from source using cached dependencies.

```sh
lake build Levine/UpperProgress.lean Levine/MiddleLayoutCoverage.lean Levine/RankSevenCorePlacement.lean
lake build Levine/PhysicalSignedSheetRows.lean Levine/BookPairSiblingBudget.lean
```

Lean also rechecked the proof of all twelve book seatings and accepted the example above with exactly the two stated hypotheses. For `BookPair.Verified.all_current_seats`, `#print axioms` reported `propext`, `Classical.choice`, and `Quot.sound`. [Seating proof](Levine/BookPairProgress/CurrentSeatingProof.lean)

The branch includes unfinished modules outside the default `import Levine`. The broader replay script `sh check.sh` includes draft rank-seven files and encounters the error described above if it reaches that module.
