import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group96 : List (Fin (Archive.count 4)) := [⟨5585, by decide⟩, ⟨5602, by decide⟩, ⟨5608, by decide⟩, ⟨5610, by decide⟩, ⟨5612, by decide⟩, ⟨5614, by decide⟩, ⟨5615, by decide⟩, ⟨5622, by decide⟩, ⟨5628, by decide⟩, ⟨5662, by decide⟩, ⟨5698, by decide⟩, ⟨5798, by decide⟩, ⟨5800, by decide⟩, ⟨5841, by decide⟩, ⟨5917, by decide⟩, ⟨5923, by decide⟩]

private theorem passed96 : (group96.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked96 (k : Fin (Archive.count 4)) (mem : k ∈ group96) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed96 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
