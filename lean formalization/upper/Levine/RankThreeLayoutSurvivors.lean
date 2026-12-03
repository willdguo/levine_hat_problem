import Levine.MarkedCensusThree
import Levine.RankThreeHyperplanePricesComplete
import Levine.RankThreeHyperplaneLinearPricesComplete

/-! Every other rank-three chart is already disposed of by an impossible
normal, a weighted-star inequality, a marked edge, or an exterior price. -/
namespace Levine.RankThreePhysical

open Anchor CutSpace SpaceCensus PhysicalChartRanks
open private weightedThree from Levine.MarkedCensusThree

def needed (k : ℕ) :=
  (PhysicalPlaneArchive.normal 3 k == 0) && !WeightedStarData.selected 3 k &&
    (RankThreeMasks.choice k == 0) && !RankThreeHyperplanePrices.selected k &&
    !RankThreeHyperplaneLinearPrices.selected k

theorem of_survivors (rest : ∀ k : Fin (Archive.count 3), needed k.val = true →
    Checked (Archive.basis 3 k.val)) (k : Fin (Archive.count 3)) :
    Checked (Archive.basis 3 k.val) := by
  intro n i j distinct odd image f high
  by_cases plane : PhysicalPlaneArchive.normal 3 k.val = 0
  · cases weighted : WeightedStarData.selected 3 k.val with
    | true =>
      exact WeightedStarCharts.checked_of_test (Or.inl rfl) k weighted
        (weightedThree k.val (Nat.zero_le _) k.isLt) i j distinct odd image f high
    | false =>
      by_cases mark : RankThreeMasks.choice k.val = 0
      · cases discrete : RankThreeHyperplanePrices.selected k.val with
        | true => exact RankThreeHyperplanePrices.checked k discrete i j distinct odd image f high
        | false =>
          cases linear : RankThreeHyperplaneLinearPrices.selected k.val with
          | true => exact RankThreeHyperplaneLinearPrices.checked k linear i j distinct odd image f high
          | false => exact rest k (by simp [needed, plane, weighted, mark, discrete, linear]) i j distinct odd image f high
      · exact RankThreeMasks.checked k mark i j distinct odd image f high
  · exact (PhysicalPlaneArchive.excludes (by decide) (by decide) k plane i j distinct image.le).elim

end Levine.RankThreePhysical
