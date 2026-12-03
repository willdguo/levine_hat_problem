import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group112 : List (Fin (Archive.count 3)) := [⟨1374, by decide⟩, ⟨1376, by decide⟩, ⟨1377, by decide⟩, ⟨1382, by decide⟩, ⟨1395, by decide⟩, ⟨1406, by decide⟩, ⟨1407, by decide⟩, ⟨1409, by decide⟩, ⟨1416, by decide⟩, ⟨1417, by decide⟩, ⟨1421, by decide⟩, ⟨1424, by decide⟩, ⟨1425, by decide⟩, ⟨1426, by decide⟩, ⟨1433, by decide⟩, ⟨1437, by decide⟩]

private theorem passed112 : (group112.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked112 (k : Fin (Archive.count 3)) (mem : k ∈ group112) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed112 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
