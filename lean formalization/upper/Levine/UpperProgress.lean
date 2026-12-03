import Levine.PhysicalRemainder
import Levine.BookPairProgress.CurrentCases

/-! The outstanding graph cases, seatings, and price checks are finite
and independent of the number of hats used by either player. -/
namespace Levine

/-- These finite checks suffice for all almost-everywhere measurable
rules on two independent infinite stacks of fair hats. -/
theorem unrestrictedUpperBound_of_current_cases
    (graphs : PhysicalRemainder.Required)
    (seats : ∀ j : Fin 155, j ∈ BookPair.Verified.currentSeats → BookPair.Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.currentDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_certified_census_and_book_pairs
    (MarkedCensus.census (PhysicalRemainder.marked graphs))
    (BookPair.Verified.distinct_pairs_of_current seats prices)

/-- In particular the two players may use different measurable rules,
each of which can see the other player's entire stack. -/
theorem winProbability_le_of_current_cases
    (graphs : PhysicalRemainder.Required)
    (seats : ∀ j : Fin 155, j ∈ BookPair.Verified.currentSeats → BookPair.Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.currentDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced)
    (f g : Rule) (hf : Measurable f) (hg : Measurable g) : winProbability f g ≤ 7 / 20 :=
  unrestrictedUpperBound_of_current_cases graphs seats prices f g hf.aemeasurable hg.aemeasurable

end Levine
