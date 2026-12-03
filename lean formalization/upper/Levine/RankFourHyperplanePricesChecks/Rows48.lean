import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group48 : List (Fin (Archive.count 4)) := [⟨2777, by decide⟩, ⟨3007, by decide⟩, ⟨3016, by decide⟩, ⟨3040, by decide⟩, ⟨3100, by decide⟩, ⟨3121, by decide⟩, ⟨3126, by decide⟩, ⟨3131, by decide⟩, ⟨3136, by decide⟩, ⟨3165, by decide⟩, ⟨3167, by decide⟩, ⟨3270, by decide⟩, ⟨3279, by decide⟩, ⟨3306, by decide⟩, ⟨3309, by decide⟩, ⟨3318, by decide⟩]

private theorem passed48 : (group48.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked48 (k : Fin (Archive.count 4)) (mem : k ∈ group48) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed48 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
