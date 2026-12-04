import Levine.PhysicalRemainder
import Levine.BookPairProgress.CurrentSeatingProof
import Levine.GameValue

/-! The remaining graph and book-price checks are independent of the
number of hats used by either player. -/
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

/-- All regular-book seatings have been checked. Only graph classification
and the listed diagram prices are needed for the upper bound. -/
theorem unrestrictedUpperBound_of_graphs_and_prices
    (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.currentDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_current_cases graphs BookPair.Verified.all_current_seats prices

/-- The measurable two-player game has value 7/20 given the remaining finite checks. -/
theorem gameValue_eq_of_graphs_and_prices
    (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.currentDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) : gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (unrestrictedUpperBound_of_graphs_and_prices graphs prices)

end Levine
