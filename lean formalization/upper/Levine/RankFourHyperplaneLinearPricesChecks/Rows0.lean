import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group0 : List (Fin (Archive.count 4)) := [⟨269, by decide⟩, ⟨326, by decide⟩, ⟨629, by decide⟩, ⟨671, by decide⟩, ⟨683, by decide⟩, ⟨705, by decide⟩, ⟨1034, by decide⟩, ⟨1043, by decide⟩, ⟨1057, by decide⟩, ⟨1111, by decide⟩, ⟨1135, by decide⟩, ⟨1147, by decide⟩, ⟨1156, by decide⟩, ⟨1181, by decide⟩, ⟨1338, by decide⟩, ⟨1415, by decide⟩]

private theorem passed0 : (group0.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked0 (k : Fin (Archive.count 4)) (mem : k ∈ group0) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed0 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
