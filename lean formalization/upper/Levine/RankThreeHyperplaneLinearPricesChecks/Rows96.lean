import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group96 : List (Fin (Archive.count 3)) := [⟨1177, by decide⟩, ⟨1187, by decide⟩, ⟨1189, by decide⟩, ⟨1195, by decide⟩, ⟨1213, by decide⟩, ⟨1216, by decide⟩, ⟨1219, by decide⟩, ⟨1221, by decide⟩, ⟨1222, by decide⟩, ⟨1224, by decide⟩, ⟨1225, by decide⟩, ⟨1227, by decide⟩, ⟨1236, by decide⟩, ⟨1242, by decide⟩, ⟨1247, by decide⟩, ⟨1251, by decide⟩]

private theorem passed96 : (group96.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked96 (k : Fin (Archive.count 3)) (mem : k ∈ group96) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed96 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
