import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group112 : List (Fin (Archive.count 4)) := [⟨5925, by decide⟩, ⟨5926, by decide⟩, ⟨5929, by decide⟩, ⟨5935, by decide⟩]

private theorem passed112 : (group112.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked112 (k : Fin (Archive.count 4)) (mem : k ∈ group112) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed112 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
