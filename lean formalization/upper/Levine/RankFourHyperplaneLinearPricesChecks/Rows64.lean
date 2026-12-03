import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group64 : List (Fin (Archive.count 4)) := [⟨4253, by decide⟩, ⟨4269, by decide⟩, ⟨4364, by decide⟩, ⟨4377, by decide⟩, ⟨4396, by decide⟩, ⟨4447, by decide⟩, ⟨4470, by decide⟩, ⟨4535, by decide⟩, ⟨4567, by decide⟩, ⟨4574, by decide⟩, ⟨4618, by decide⟩, ⟨4627, by decide⟩, ⟨4640, by decide⟩, ⟨4845, by decide⟩, ⟨5042, by decide⟩, ⟨5207, by decide⟩]

private theorem passed64 : (group64.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked64 (k : Fin (Archive.count 4)) (mem : k ∈ group64) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed64 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
