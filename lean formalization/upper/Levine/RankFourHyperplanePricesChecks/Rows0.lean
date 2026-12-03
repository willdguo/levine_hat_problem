import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group0 : List (Fin (Archive.count 4)) := [⟨169, by decide⟩, ⟨171, by decide⟩, ⟨177, by decide⟩, ⟨184, by decide⟩, ⟨289, by decide⟩, ⟨388, by decide⟩, ⟨404, by decide⟩, ⟨522, by decide⟩, ⟨523, by decide⟩, ⟨526, by decide⟩, ⟨527, by decide⟩, ⟨621, by decide⟩, ⟨625, by decide⟩, ⟨640, by decide⟩, ⟨649, by decide⟩, ⟨949, by decide⟩]

private theorem passed0 : (group0.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked0 (k : Fin (Archive.count 4)) (mem : k ∈ group0) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed0 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
