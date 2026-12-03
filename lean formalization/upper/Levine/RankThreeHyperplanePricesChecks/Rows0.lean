import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group0 : List (Fin (Archive.count 3)) := [⟨179, by decide⟩, ⟨198, by decide⟩, ⟨215, by decide⟩, ⟨225, by decide⟩, ⟨360, by decide⟩, ⟨407, by decide⟩, ⟨408, by decide⟩, ⟨426, by decide⟩, ⟨506, by decide⟩, ⟨544, by decide⟩, ⟨629, by decide⟩, ⟨643, by decide⟩, ⟨702, by decide⟩, ⟨710, by decide⟩, ⟨714, by decide⟩, ⟨715, by decide⟩]

private theorem passed0 : (group0.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked0 (k : Fin (Archive.count 3)) (mem : k ∈ group0) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed0 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
