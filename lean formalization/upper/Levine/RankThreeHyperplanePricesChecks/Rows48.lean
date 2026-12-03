import Levine.RankThreeHyperplanePrices

namespace Levine.RankThreeHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group48 : List (Fin (Archive.count 3)) := [⟨930, by decide⟩, ⟨934, by decide⟩, ⟨936, by decide⟩, ⟨939, by decide⟩, ⟨946, by decide⟩, ⟨948, by decide⟩, ⟨954, by decide⟩, ⟨964, by decide⟩, ⟨969, by decide⟩, ⟨1002, by decide⟩, ⟨1005, by decide⟩, ⟨1008, by decide⟩, ⟨1015, by decide⟩, ⟨1022, by decide⟩, ⟨1055, by decide⟩, ⟨1094, by decide⟩]

private theorem passed48 : (group48.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked48 (k : Fin (Archive.count 3)) (mem : k ∈ group48) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed48 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplanePrices
