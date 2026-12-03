import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group112 : List (Fin (Archive.count 4)) := [⟨5276, by decide⟩, ⟨5278, by decide⟩, ⟨5281, by decide⟩, ⟨5290, by decide⟩, ⟨5311, by decide⟩, ⟨5324, by decide⟩, ⟨5355, by decide⟩, ⟨5427, by decide⟩, ⟨5474, by decide⟩, ⟨5498, by decide⟩, ⟨5513, by decide⟩, ⟨5539, by decide⟩, ⟨5582, by decide⟩, ⟨5588, by decide⟩, ⟨5807, by decide⟩, ⟨5818, by decide⟩]

private theorem passed112 : (group112.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked112 (k : Fin (Archive.count 4)) (mem : k ∈ group112) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed112 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
