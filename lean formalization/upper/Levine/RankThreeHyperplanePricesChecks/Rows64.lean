import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group64 : List (Fin (Archive.count 3)) := [⟨1095, by decide⟩, ⟨1099, by decide⟩, ⟨1106, by decide⟩, ⟨1108, by decide⟩, ⟨1109, by decide⟩, ⟨1110, by decide⟩, ⟨1112, by decide⟩, ⟨1122, by decide⟩, ⟨1127, by decide⟩, ⟨1130, by decide⟩, ⟨1133, by decide⟩, ⟨1134, by decide⟩, ⟨1140, by decide⟩, ⟨1163, by decide⟩, ⟨1167, by decide⟩, ⟨1170, by decide⟩]

private theorem passed64 : (group64.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked64 (k : Fin (Archive.count 3)) (mem : k ∈ group64) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed64 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
