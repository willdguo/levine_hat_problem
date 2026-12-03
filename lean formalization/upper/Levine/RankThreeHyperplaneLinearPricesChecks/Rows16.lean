import Levine.RankThreeHyperplaneLinearPrices

namespace Levine.RankThreeHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group16 : List (Fin (Archive.count 3)) := [⟨540, by decide⟩, ⟨543, by decide⟩, ⟨553, by decide⟩, ⟨554, by decide⟩, ⟨559, by decide⟩, ⟨566, by decide⟩, ⟨570, by decide⟩, ⟨587, by decide⟩, ⟨596, by decide⟩, ⟨599, by decide⟩, ⟨600, by decide⟩, ⟨602, by decide⟩, ⟨639, by decide⟩, ⟨658, by decide⟩, ⟨662, by decide⟩, ⟨677, by decide⟩]

private theorem passed16 : (group16.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked16 (k : Fin (Archive.count 3)) (mem : k ∈ group16) : Checked (Archive.basis 3 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed16 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankThreeHyperplaneLinearPrices
