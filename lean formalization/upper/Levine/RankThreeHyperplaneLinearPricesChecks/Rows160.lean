import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group160 : List (Fin (Archive.count 3)) := [⟨1504, by decide⟩, ⟨1506, by decide⟩]

private theorem passed160 : (group160.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked160 (k : Fin (Archive.count 3)) (mem : k ∈ group160) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed160 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
