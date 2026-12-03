import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group128 : List (Fin (Archive.count 4)) := [⟨5820, by decide⟩, ⟨5821, by decide⟩, ⟨5826, by decide⟩, ⟨5830, by decide⟩, ⟨5838, by decide⟩, ⟨5865, by decide⟩, ⟨5868, by decide⟩, ⟨5885, by decide⟩, ⟨5887, by decide⟩, ⟨5889, by decide⟩, ⟨5911, by decide⟩, ⟨5912, by decide⟩, ⟨5920, by decide⟩, ⟨5941, by decide⟩]

private theorem passed128 : (group128.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked128 (k : Fin (Archive.count 4)) (mem : k ∈ group128) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed128 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
