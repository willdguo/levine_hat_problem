import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group112 : List (Fin (Archive.count 3)) := [⟨1262, by decide⟩, ⟨1267, by decide⟩, ⟨1270, by decide⟩, ⟨1277, by decide⟩, ⟨1278, by decide⟩, ⟨1280, by decide⟩, ⟨1296, by decide⟩, ⟨1297, by decide⟩, ⟨1306, by decide⟩, ⟨1309, by decide⟩, ⟨1311, by decide⟩, ⟨1332, by decide⟩, ⟨1345, by decide⟩, ⟨1346, by decide⟩, ⟨1350, by decide⟩, ⟨1355, by decide⟩]

private theorem passed112 : (group112.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked112 (k : Fin (Archive.count 3)) (mem : k ∈ group112) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed112 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
