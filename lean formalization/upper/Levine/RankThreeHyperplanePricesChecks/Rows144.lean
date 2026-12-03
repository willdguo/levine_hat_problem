import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group144 : List (Fin (Archive.count 3)) := [⟨1516, by decide⟩]

private theorem passed144 : (group144.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked144 (k : Fin (Archive.count 3)) (mem : k ∈ group144) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed144 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
