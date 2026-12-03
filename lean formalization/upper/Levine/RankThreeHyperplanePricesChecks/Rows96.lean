import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group96 : List (Fin (Archive.count 3)) := [⟨1287, by decide⟩, ⟨1300, by decide⟩, ⟨1305, by decide⟩, ⟨1308, by decide⟩, ⟨1315, by decide⟩, ⟨1318, by decide⟩, ⟨1320, by decide⟩, ⟨1329, by decide⟩, ⟨1330, by decide⟩, ⟨1333, by decide⟩, ⟨1339, by decide⟩, ⟨1341, by decide⟩, ⟨1344, by decide⟩, ⟨1357, by decide⟩, ⟨1362, by decide⟩, ⟨1370, by decide⟩]

private theorem passed96 : (group96.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked96 (k : Fin (Archive.count 3)) (mem : k ∈ group96) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed96 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
