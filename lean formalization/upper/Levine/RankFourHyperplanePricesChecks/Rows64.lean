import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group64 : List (Fin (Archive.count 4)) := [⟨3389, by decide⟩, ⟨3444, by decide⟩, ⟨3449, by decide⟩, ⟨3471, by decide⟩, ⟨3481, by decide⟩, ⟨3624, by decide⟩, ⟨3787, by decide⟩, ⟨3802, by decide⟩, ⟨3806, by decide⟩, ⟨3820, by decide⟩, ⟨3832, by decide⟩, ⟨3833, by decide⟩, ⟨3842, by decide⟩, ⟨3876, by decide⟩, ⟨3878, by decide⟩, ⟨3976, by decide⟩]

private theorem passed64 : (group64.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked64 (k : Fin (Archive.count 4)) (mem : k ∈ group64) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed64 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
