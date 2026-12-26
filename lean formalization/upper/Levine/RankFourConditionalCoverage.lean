import Levine.OldMiddleRankFourMasks
import Levine.RankFourCompactBase
import Levine.RankFourDoubleMarkedData.Complete
import Levine.MarkedCutTests
import Levine.Quotient.CensusBoolean

namespace Levine.RankFourConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open OldMiddleRankFour
open SpaceCensus.CensusTable

private def rowTest (k : ℕ) : Bool :=
  (RankFourCompactBase.base k && !oldMask.testBit k && !RankFourDoubleMarked.selected k) == openMask.testBit k

private theorem rowTests :
    (List.range (Archive.count 4)).all rowTest = true := by kernel_check_true

theorem residual_eq (k : Fin (Archive.count 4)) :
    (RankFourCompactBase.base k.val && !oldMask.testBit k.val && !RankFourDoubleMarked.selected k.val) =
      openMask.testBit k.val := by
  have h := List.all_eq_true.mp rowTests k.val (List.mem_range.mpr k.isLt)
  exact beq_iff_eq.mp h

def remaining (new : Verified 4) (k : ℕ) : Bool :=
  openMask.testBit k && !new.bits.testBit k

theorem checked (old : Verified 4) (oldEq : old.bits = oldMask)
    (new : Verified 4) (k : Fin (Archive.count 4))
    (keep : MarkedCensus.remaining 4 k.val = true)
    (rest : remaining new k.val = true → Checked (Archive.basis 4 k.val)) :
    Checked (Archive.basis 4 k.val) := by
  by_cases ho : oldMask.testBit k.val = true
  · exact old.sound k (by simpa only [oldEq] using ho)
  by_cases hm : RankFourDoubleMarked.selected k.val = true
  · exact RankFourDoubleMarked.checked_of_quickTest k MarkedCutTable.all_words hm
      (RankFourDoubleMarked.quick_of_accept (RankFourDoubleMarked.all k.val (Nat.zero_le _) k.isLt) hm)
  by_cases hn : new.bits.testBit k.val = true
  · exact new.sound k hn
  have hb : RankFourCompactBase.base k.val = true := (RankFourCompactBase.base_eq k).symm.trans keep
  have hop : openMask.testBit k.val = true := by
    rw [← residual_eq k]
    simp [hb, ho, hm]
  exact rest (by simp [remaining, hop, hn])

end Levine.RankFourConditionalCoverage
