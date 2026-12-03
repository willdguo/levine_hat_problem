import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group48 : List (Fin (Archive.count 3)) := [⟨806, by decide⟩, ⟨809, by decide⟩, ⟨813, by decide⟩, ⟨818, by decide⟩, ⟨837, by decide⟩, ⟨840, by decide⟩, ⟨843, by decide⟩, ⟨845, by decide⟩, ⟨849, by decide⟩, ⟨866, by decide⟩, ⟨870, by decide⟩, ⟨882, by decide⟩, ⟨883, by decide⟩, ⟨885, by decide⟩, ⟨895, by decide⟩, ⟨900, by decide⟩]

private theorem passed48 : (group48.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked48 (k : Fin (Archive.count 3)) (mem : k ∈ group48) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed48 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
