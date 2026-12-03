import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group64 : List (Fin (Archive.count 3)) := [⟨901, by decide⟩, ⟨907, by decide⟩, ⟨916, by decide⟩, ⟨917, by decide⟩, ⟨919, by decide⟩, ⟨937, by decide⟩, ⟨945, by decide⟩, ⟨951, by decide⟩, ⟨952, by decide⟩, ⟨956, by decide⟩, ⟨960, by decide⟩, ⟨963, by decide⟩, ⟨979, by decide⟩, ⟨980, by decide⟩, ⟨1007, by decide⟩, ⟨1016, by decide⟩]

private theorem passed64 : (group64.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked64 (k : Fin (Archive.count 3)) (mem : k ∈ group64) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed64 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
