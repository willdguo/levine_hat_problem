import Levine.PhysicalRemainder
import Levine.RankThreeMass26Complete
import Levine.RankThreeLowCharts.Registry
import Levine.RankThreeLowSigned

/-! Exhaustiveness of the rank-three archive. The equality below checks
the identities of the rows left by the first classification, including
their order. A count of rows alone would not suffice. -/
namespace Levine.RankThreeComplete

open SpaceCensus PhysicalChartRanks RankThreeLowCharts
open private selectedThree from Levine.MarkedCensusThree
open private prior from Levine.RankThreeMass26Complete

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem rows :
    ((List.range (Archive.count 3)).filter (fun k =>
      selectedThree k && !RankThreeMass26Complete.selected k)) = indices := by
  decide +kernel

theorem checked (k : Fin (Archive.count 3)) (keep : PhysicalRemainder.remaining 3 k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  by_cases first : RankThreeMass26Complete.selected k.val = true
  · exact RankThreeMass26Complete.checked k first
  have mem : k.val ∈ indices := by
    rw [← rows]
    exact List.mem_filter.mpr ⟨List.mem_range.mpr k.isLt,
      Bool.and_eq_true_iff.mpr ⟨(prior k).symm.trans (Bool.and_eq_true_iff.mp keep).1, by simp [first]⟩⟩
  exact registry k.val mem RankThreeLowSigned.listed

end Levine.RankThreeComplete
