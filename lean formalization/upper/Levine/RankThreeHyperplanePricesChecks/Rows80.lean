import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group80 : List (Fin (Archive.count 3)) := [⟨1176, by decide⟩, ⟨1179, by decide⟩, ⟨1180, by decide⟩, ⟨1210, by decide⟩, ⟨1226, by decide⟩, ⟨1238, by decide⟩, ⟨1243, by decide⟩, ⟨1245, by decide⟩, ⟨1249, by decide⟩, ⟨1252, by decide⟩, ⟨1259, by decide⟩, ⟨1265, by decide⟩, ⟨1271, by decide⟩, ⟨1273, by decide⟩, ⟨1276, by decide⟩, ⟨1285, by decide⟩]

private theorem passed80 : (group80.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked80 (k : Fin (Archive.count 3)) (mem : k ∈ group80) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed80 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
