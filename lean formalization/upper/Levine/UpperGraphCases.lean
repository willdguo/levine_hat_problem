import Levine.UpperProgress
import Levine.BookPairProgress.CurrentDiagramProof

/-! All book seating and diagram checks are discharged. The remaining input
is the graph classification in quotient dimensions three through six. -/
namespace Levine

theorem unrestrictedUpperBound_of_physicalRemainder
    (graphs : PhysicalRemainder.Required) : UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_graphs_and_prices graphs BookPair.Verified.all_current_diagrams

/-- The two rules can be different and can depend on the entire observed stack. -/
theorem winProbability_le_of_physicalRemainder (graphs : PhysicalRemainder.Required)
    (f g : Rule) (hf : Measurable f) (hg : Measurable g) :
    winProbability f g ≤ 7 / 20 :=
  unrestrictedUpperBound_of_physicalRemainder graphs f g hf.aemeasurable hg.aemeasurable

theorem gameValue_eq_of_physicalRemainder
    (graphs : PhysicalRemainder.Required) : gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (unrestrictedUpperBound_of_physicalRemainder graphs)

end Levine
