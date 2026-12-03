import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group80 : List (Fin (Archive.count 3)) := [⟨1035, by decide⟩, ⟨1050, by decide⟩, ⟨1067, by decide⟩, ⟨1120, by decide⟩, ⟨1124, by decide⟩, ⟨1128, by decide⟩, ⟨1129, by decide⟩, ⟨1131, by decide⟩, ⟨1135, by decide⟩, ⟨1136, by decide⟩, ⟨1141, by decide⟩, ⟨1146, by decide⟩, ⟨1149, by decide⟩, ⟨1158, by decide⟩, ⟨1159, by decide⟩, ⟨1161, by decide⟩]

private theorem passed80 : (group80.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked80 (k : Fin (Archive.count 3)) (mem : k ∈ group80) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed80 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
