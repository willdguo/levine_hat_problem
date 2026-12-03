import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group128 : List (Fin (Archive.count 3)) := [⟨1443, by decide⟩, ⟨1448, by decide⟩, ⟨1452, by decide⟩, ⟨1464, by decide⟩, ⟨1465, by decide⟩, ⟨1473, by decide⟩, ⟨1474, by decide⟩, ⟨1476, by decide⟩, ⟨1477, by decide⟩, ⟨1482, by decide⟩, ⟨1487, by decide⟩, ⟨1489, by decide⟩, ⟨1490, by decide⟩, ⟨1495, by decide⟩, ⟨1501, by decide⟩, ⟨1511, by decide⟩]

private theorem passed128 : (group128.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked128 (k : Fin (Archive.count 3)) (mem : k ∈ group128) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed128 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
