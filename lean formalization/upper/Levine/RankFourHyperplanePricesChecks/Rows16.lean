import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group16 : List (Fin (Archive.count 4)) := [⟨952, by decide⟩, ⟨993, by decide⟩, ⟨995, by decide⟩, ⟨1038, by decide⟩, ⟨1096, by decide⟩, ⟨1124, by decide⟩, ⟨1279, by decide⟩, ⟨1314, by decide⟩, ⟨1386, by decide⟩, ⟨1394, by decide⟩, ⟨1499, by decide⟩, ⟨1515, by decide⟩, ⟨1590, by decide⟩, ⟨1629, by decide⟩, ⟨1640, by decide⟩, ⟨1656, by decide⟩]

private theorem passed16 : (group16.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked16 (k : Fin (Archive.count 4)) (mem : k ∈ group16) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed16 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
