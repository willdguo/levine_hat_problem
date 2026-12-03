import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group48 : List (Fin (Archive.count 4)) := [⟨3366, by decide⟩, ⟨3393, by decide⟩, ⟨3400, by decide⟩, ⟨3451, by decide⟩, ⟨3510, by decide⟩, ⟨3680, by decide⟩, ⟨3682, by decide⟩, ⟨3696, by decide⟩, ⟨3764, by decide⟩, ⟨3811, by decide⟩, ⟨3819, by decide⟩, ⟨3841, by decide⟩, ⟨3897, by decide⟩, ⟨3964, by decide⟩, ⟨4027, by decide⟩, ⟨4129, by decide⟩]

private theorem passed48 : (group48.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked48 (k : Fin (Archive.count 4)) (mem : k ∈ group48) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed48 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
