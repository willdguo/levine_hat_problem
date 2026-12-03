import Levine.RankFourHyperplanePrices

namespace Levine.RankFourHyperplanePrices
open SpaceCensus PhysicalChartRanks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def group32 : List (Fin (Archive.count 4)) := [⟨1776, by decide⟩, ⟨1781, by decide⟩, ⟨1834, by decide⟩, ⟨1844, by decide⟩, ⟨1864, by decide⟩, ⟨1874, by decide⟩, ⟨1877, by decide⟩, ⟨1897, by decide⟩, ⟨2134, by decide⟩, ⟨2142, by decide⟩, ⟨2252, by decide⟩, ⟨2463, by decide⟩, ⟨2548, by decide⟩, ⟨2700, by decide⟩, ⟨2716, by decide⟩, ⟨2746, by decide⟩]

private theorem passed32 : (group32.all fun k => selected k.val && test k.val) = true :=
  by kernel_check_true

theorem checked32 (k : Fin (Archive.count 4)) (mem : k ∈ group32) : Checked (Archive.basis 4 k.val) := by
  obtain ⟨sel, ok⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp passed32 k mem)
  intro n
  exact checked_of_test k sel ok

end Levine.RankFourHyperplanePrices
