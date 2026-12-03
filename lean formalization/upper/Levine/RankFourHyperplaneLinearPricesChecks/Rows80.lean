import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group80 : List (Fin (Archive.count 4)) := [⟨5284, by decide⟩, ⟨5292, by decide⟩, ⟨5314, by decide⟩, ⟨5318, by decide⟩, ⟨5329, by decide⟩, ⟨5388, by decide⟩, ⟨5402, by decide⟩, ⟨5417, by decide⟩, ⟨5464, by decide⟩, ⟨5478, by decide⟩, ⟨5482, by decide⟩, ⟨5488, by decide⟩, ⟨5494, by decide⟩, ⟨5546, by decide⟩, ⟨5557, by decide⟩, ⟨5571, by decide⟩]

private theorem passed80 : (group80.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked80 (k : Fin (Archive.count 4)) (mem : k ∈ group80) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed80 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
