import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group80 : List (Fin (Archive.count 4)) := [⟨3993, by decide⟩, ⟨4043, by decide⟩, ⟨4046, by decide⟩, ⟨4066, by decide⟩, ⟨4167, by decide⟩, ⟨4267, by decide⟩, ⟨4424, by decide⟩, ⟨4527, by decide⟩, ⟨4539, by decide⟩, ⟨4573, by decide⟩, ⟨4575, by decide⟩, ⟨4583, by decide⟩, ⟨4599, by decide⟩, ⟨4622, by decide⟩, ⟨4632, by decide⟩, ⟨4638, by decide⟩]

private theorem passed80 : (group80.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked80 (k : Fin (Archive.count 4)) (mem : k ∈ group80) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed80 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
