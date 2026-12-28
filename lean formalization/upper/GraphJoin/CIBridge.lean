import GraphJoin.CIPartition
import Levine.GraphOpenMasks
import Levine.UpperGraphCases

/-! The proof of rank three and the disjoint proof segments of ranks four
through six suffice to discharge the entire graph hypothesis. -/
namespace Levine.CI
open SpaceCensus PhysicalChartRanks PhysicalRemainder

def Three : Prop := ∀ k : Fin (Archive.count 3), MarkedCensus.remaining 3 k.val = true →
  Checked (Archive.basis 3 k.val)

theorem physical (h3 : Three) (h4 : Covers 4 OldMiddleRankFour.openMask)
    (h5 : Covers 5 OldMiddleRankFive.openMask)
    (h6 : Covers 6 OldMiddleRankSix.openMask) : PhysicalRemainder.Required := by
  intro r lo hi k keep
  rcases (show r = 3 ∨ r = 4 ∨ r = 5 ∨ r = 6 by omega) with rfl | rfl | rfl | rfl
  · exact h3 k (Bool.and_eq_true_iff.mp keep).1
  · exact h4 k ((four_mask k).symm.trans keep)
  · exact h5 k ((five_mask k).symm.trans keep)
  · exact h6 k ((six_mask k).symm.trans keep)

theorem total : count 3 + count 4 + count 5 + count 6 = 3882 := by
  rw [three_count, four_count, five_count, six_count]

theorem upper_of_segments (h3 : Three) (h4 : Segments 4 Plan.masks4)
    (h5 : Segments 5 Plan.masks5) (h6 : Segments 6 Plan.masks6) :
    UnrestrictedUpperBound :=
  unrestrictedUpperBound_of_physicalRemainder
    (physical h3 (Plan.exact4.sound h4) (Plan.exact5.sound h5) (Plan.exact6.sound h6))

theorem value_of_segments (h3 : Three) (h4 : Segments 4 Plan.masks4)
    (h5 : Segments 5 Plan.masks5) (h6 : Segments 6 Plan.masks6) : gameValue = 7 / 20 :=
  gameValue_eq_of_unrestrictedUpperBound (upper_of_segments h3 h4 h5 h6)

end Levine.CI
