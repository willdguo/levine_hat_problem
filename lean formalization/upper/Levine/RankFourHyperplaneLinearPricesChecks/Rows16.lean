import Levine.RankFourHyperplaneLinearPrices

namespace Levine.RankFourHyperplaneLinearPrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group16 : List (Fin (Archive.count 4)) := [⟨1417, by decide⟩, ⟨1425, by decide⟩, ⟨1541, by decide⟩, ⟨1631, by decide⟩, ⟨1673, by decide⟩, ⟨1687, by decide⟩, ⟨1694, by decide⟩, ⟨1731, by decide⟩, ⟨1734, by decide⟩, ⟨1762, by decide⟩, ⟨1854, by decide⟩, ⟨1861, by decide⟩, ⟨1985, by decide⟩, ⟨2152, by decide⟩, ⟨2207, by decide⟩, ⟨2216, by decide⟩]

private theorem passed16 : (group16.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked16 (k : Fin (Archive.count 4)) (mem : k ∈ group16) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed16 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplaneLinearPrices
