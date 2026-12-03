import Levine.PhysicalRemainder
import Levine.BookPairProgress.RegularPairs

/-! The placement argument for regular books covers arbitrary overlaps
between the players' hats. The remaining finite obligations concern the
surviving physical graphs and the prices of the listed book diagrams. -/
namespace Levine

/-- Every pair of almost-everywhere measurable rules on independent fair
stacks obeys the upper bound once the remaining graphs and prices are checked. -/
theorem unrestrictedUpperBound_of_remaining_graphs_and_book_prices
    (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.unpricedDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_certified_census_and_book_pairs
    (MarkedCensus.census (PhysicalRemainder.marked graphs))
    (BookPair.Verified.distinct_pairs_of_remaining_prices prices)

/-- Ordinary measurable rules may differ and may each read the other player's entire stack. -/
theorem winProbability_le_of_remaining_graphs_and_book_prices
    (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.unpricedDiagrams →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced)
    (f g : Rule) (hf : Measurable f) (hg : Measurable g) : winProbability f g ≤ 7 / 20 :=
  unrestrictedUpperBound_of_remaining_graphs_and_book_prices graphs prices f g hf.aemeasurable hg.aemeasurable

end Levine
