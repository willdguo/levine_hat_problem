import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group96 : List (Fin (Archive.count 4)) := [⟨4648, by decide⟩, ⟨4668, by decide⟩, ⟨4714, by decide⟩, ⟨4770, by decide⟩, ⟨4781, by decide⟩, ⟨4818, by decide⟩, ⟨4834, by decide⟩, ⟨4866, by decide⟩, ⟨4877, by decide⟩, ⟨4878, by decide⟩, ⟨4958, by decide⟩, ⟨5026, by decide⟩, ⟨5057, by decide⟩, ⟨5085, by decide⟩, ⟨5179, by decide⟩, ⟨5268, by decide⟩]

private theorem passed96 : (group96.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked96 (k : Fin (Archive.count 4)) (mem : k ∈ group96) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed96 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
