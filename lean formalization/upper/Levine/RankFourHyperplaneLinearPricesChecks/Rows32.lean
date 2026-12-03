import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group32 : List (Fin (Archive.count 4)) := [⟨2460, by decide⟩, ⟨2461, by decide⟩, ⟨2470, by decide⟩, ⟨2520, by decide⟩, ⟨2686, by decide⟩, ⟨2695, by decide⟩, ⟨2696, by decide⟩, ⟨2724, by decide⟩, ⟨3005, by decide⟩, ⟨3209, by decide⟩, ⟨3216, by decide⟩, ⟨3238, by decide⟩, ⟨3239, by decide⟩, ⟨3304, by decide⟩, ⟨3330, by decide⟩, ⟨3331, by decide⟩]

private theorem passed32 : (group32.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked32 (k : Fin (Archive.count 4)) (mem : k ∈ group32) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed32 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
