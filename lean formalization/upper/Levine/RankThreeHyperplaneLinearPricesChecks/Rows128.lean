import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group128 : List (Fin (Archive.count 3)) := [⟨1363, by decide⟩, ⟨1371, by decide⟩, ⟨1372, by decide⟩, ⟨1378, by decide⟩, ⟨1379, by decide⟩, ⟨1386, by decide⟩, ⟨1387, by decide⟩, ⟨1396, by decide⟩, ⟨1397, by decide⟩, ⟨1404, by decide⟩, ⟨1411, by decide⟩, ⟨1412, by decide⟩, ⟨1413, by decide⟩, ⟨1420, by decide⟩, ⟨1422, by decide⟩, ⟨1423, by decide⟩]

private theorem passed128 : (group128.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked128 (k : Fin (Archive.count 3)) (mem : k ∈ group128) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed128 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
