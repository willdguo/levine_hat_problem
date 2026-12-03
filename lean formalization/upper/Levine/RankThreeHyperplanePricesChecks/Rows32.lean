import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group32 : List (Fin (Archive.count 3)) := [⟨785, by decide⟩, ⟨789, by decide⟩, ⟨817, by decide⟩, ⟨821, by decide⟩, ⟨833, by decide⟩, ⟨851, by decide⟩, ⟨852, by decide⟩, ⟨855, by decide⟩, ⟨856, by decide⟩, ⟨861, by decide⟩, ⟨869, by decide⟩, ⟨874, by decide⟩, ⟨876, by decide⟩, ⟨926, by decide⟩, ⟨927, by decide⟩, ⟨928, by decide⟩]

private theorem passed32 : (group32.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked32 (k : Fin (Archive.count 3)) (mem : k ∈ group32) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed32 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
