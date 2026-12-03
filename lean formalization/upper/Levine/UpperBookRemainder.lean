import Levine.UpperCertifiedCensus
import Levine.RegularBookProgress

/-! The graph hypothesis ranges over the surviving quotient representatives.
The two book hypotheses range over explicit lists of seatings and diagrams.
Together they suffice for two independent infinite stacks. -/

namespace Levine

/-- Every pair of almost-everywhere measurable rules obeys the sharp upper
bound once the remaining graphs, book seatings, and book prices are checked. -/
theorem unrestrictedUpperBound_of_remaining_graphs_seats_and_prices
    (graphs : CertifiedCensus.Required)
    (seats : ∀ j : Fin 155, j ∈ BookPair.Verified.remainingSeats →
      BookPair.Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.remainingRows →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) :
    UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_certified_census_and_book_pairs graphs
    (BookPair.Verified.distinct_pairs_of_remaining seats prices)

/-- In particular the two players may use different measurable rules, each
of which can depend on the other player's entire infinite stack. -/
theorem winProbability_le_of_remaining_graphs_seats_and_prices
    (graphs : CertifiedCensus.Required)
    (seats : ∀ j : Fin 155, j ∈ BookPair.Verified.remainingSeats →
      BookPair.Joint.run 0 148 j = true)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.remainingRows →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced)
    (f g : Rule) (hf : Measurable f) (hg : Measurable g) :
    winProbability f g ≤ 7 / 20 :=
  unrestrictedUpperBound_of_remaining_graphs_seats_and_prices graphs seats prices f g
    hf.aemeasurable hg.aemeasurable

end Levine
