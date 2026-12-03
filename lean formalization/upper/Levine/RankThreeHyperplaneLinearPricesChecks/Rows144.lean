import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group144 : List (Fin (Archive.count 3)) := [⟨1428, by decide⟩, ⟨1431, by decide⟩, ⟨1434, by decide⟩, ⟨1436, by decide⟩, ⟨1439, by decide⟩, ⟨1441, by decide⟩, ⟨1450, by decide⟩, ⟨1451, by decide⟩, ⟨1455, by decide⟩, ⟨1462, by decide⟩, ⟨1466, by decide⟩, ⟨1483, by decide⟩, ⟨1485, by decide⟩, ⟨1492, by decide⟩, ⟨1494, by decide⟩, ⟨1497, by decide⟩]

private theorem passed144 : (group144.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked144 (k : Fin (Archive.count 3)) (mem : k ∈ group144) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed144 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
