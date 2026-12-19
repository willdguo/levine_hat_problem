import Levine.UpperProgress
import Levine.BookPairProgress.DiagramRemainder

namespace Levine

/-- A graph classification and prices on the remaining catalogue entries
suffice for the two independent, almost-everywhere measurable rules. -/
theorem unrestrictedUpperBound_of_remaining_graphs_and_diagrams
    (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.outstanding →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) :
    UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_graphs_and_prices graphs (BookPair.Verified.of_outstanding prices)

theorem gameValue_eq_of_remaining_graphs_and_diagrams
    (graphs : PhysicalRemainder.Required)
    (prices : ∀ j : Fin 8371, j ∈ BookPair.Verified.outstanding →
      (BookPair.catalogue j).Low ∨ (BookPair.catalogue j).Priced) :
    gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (unrestrictedUpperBound_of_remaining_graphs_and_diagrams graphs prices)

end Levine
