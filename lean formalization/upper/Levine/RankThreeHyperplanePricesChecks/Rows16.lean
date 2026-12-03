import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group16 : List (Fin (Archive.count 3)) := [⟨718, by decide⟩, ⟨719, by decide⟩, ⟨724, by decide⟩, ⟨728, by decide⟩, ⟨731, by decide⟩, ⟨734, by decide⟩, ⟨736, by decide⟩, ⟨737, by decide⟩, ⟨748, by decide⟩, ⟨749, by decide⟩, ⟨755, by decide⟩, ⟨760, by decide⟩, ⟨771, by decide⟩, ⟨777, by decide⟩, ⟨779, by decide⟩, ⟨780, by decide⟩]

private theorem passed16 : (group16.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked16 (k : Fin (Archive.count 3)) (mem : k ∈ group16) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed16 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
