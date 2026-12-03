import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group32 : List (Fin (Archive.count 3)) := [⟨682, by decide⟩, ⟨685, by decide⟩, ⟨686, by decide⟩, ⟨688, by decide⟩, ⟨693, by decide⟩, ⟨700, by decide⟩, ⟨705, by decide⟩, ⟨712, by decide⟩, ⟨713, by decide⟩, ⟨722, by decide⟩, ⟨723, by decide⟩, ⟨746, by decide⟩, ⟨763, by decide⟩, ⟨783, by decide⟩, ⟨797, by decide⟩, ⟨802, by decide⟩]

private theorem passed32 : (group32.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked32 (k : Fin (Archive.count 3)) (mem : k ∈ group32) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed32 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
