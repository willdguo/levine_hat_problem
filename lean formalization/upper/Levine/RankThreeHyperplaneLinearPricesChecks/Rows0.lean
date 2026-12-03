import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group0 : List (Fin (Archive.count 3)) := [⟨139, by decide⟩, ⟨172, by decide⟩, ⟨210, by decide⟩, ⟨211, by decide⟩, ⟨214, by decide⟩, ⟨216, by decide⟩, ⟨218, by decide⟩, ⟨392, by decide⟩, ⟨393, by decide⟩, ⟨398, by decide⟩, ⟨401, by decide⟩, ⟨415, by decide⟩, ⟨418, by decide⟩, ⟨425, by decide⟩, ⟨537, by decide⟩, ⟨538, by decide⟩]

private theorem passed0 : (group0.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked0 (k : Fin (Archive.count 3)) (mem : k ∈ group0) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed0 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
