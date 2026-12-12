import Levine.UpperProgress
import Levine.BookPairProgress.CurrentDiagramProof

/-! Once the book ledgers are checked, the only remaining input is
the physical graph classification in quotient dimensions three to seven. -/
namespace Levine

theorem unrestrictedUpperBound_of_physicalRemainder
    (graphs : PhysicalRemainder.Required) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_graphs_and_prices graphs BookPair.Verified.all_current_diagrams

theorem gameValue_eq_of_physicalRemainder
    (graphs : PhysicalRemainder.Required) : gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (unrestrictedUpperBound_of_physicalRemainder graphs)

end Levine
