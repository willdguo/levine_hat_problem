import Levine.OldMiddleRankFiveMasks
import Levine.RankFiveCompactBase
import Levine.RankFiveDoubleMarkedData.Complete
import Levine.MarkedCutTests
import Levine.Quotient.CensusBoolean

namespace Levine.RankFiveConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

open OldMiddleRankFive
open SpaceCensus.CensusTable

private def rowTest (k : ℕ) : Bool :=
  (RankFiveCompactBase.base k && !oldMask.testBit k && !RankFiveDoubleMarked.selected k) == openMask.testBit k

private theorem rowTests :
    (List.range (Archive.count 5)).all rowTest = true := by kernel_check_true

theorem residual_eq (k : Fin (Archive.count 5)) :
    (RankFiveCompactBase.base k.val && !oldMask.testBit k.val && !RankFiveDoubleMarked.selected k.val) =
      openMask.testBit k.val := by
  have h := List.all_eq_true.mp rowTests k.val (List.mem_range.mpr k.isLt)
  exact beq_iff_eq.mp h

def remaining (new : Verified 5) (k : ℕ) : Bool :=
  openMask.testBit k && !new.bits.testBit k

theorem checked (old : Verified 5) (oldEq : old.bits = oldMask)
    (new : Verified 5) (k : Fin (Archive.count 5))
    (keep : MarkedCensus.remaining 5 k.val = true)
    (rest : remaining new k.val = true → Checked (Archive.basis 5 k.val)) :
    Checked (Archive.basis 5 k.val) := by
  by_cases ho : oldMask.testBit k.val = true
  · exact old.sound k (by simpa only [oldEq] using ho)
  by_cases hm : RankFiveDoubleMarked.selected k.val = true
  · exact RankFiveDoubleMarked.checked_of_quickTest k MarkedCutTable.all_words hm
      (RankFiveDoubleMarked.quick_of_accept (RankFiveDoubleMarked.all k.val (Nat.zero_le _) k.isLt) hm)
  by_cases hn : new.bits.testBit k.val = true
  · exact new.sound k hn
  have hb : RankFiveCompactBase.base k.val = true := (RankFiveCompactBase.base_eq k).symm.trans keep
  have hop : openMask.testBit k.val = true := by
    rw [← residual_eq k]
    simp [hb, ho, hm]
  exact rest (by simp [remaining, hop, hn])

end Levine.RankFiveConditionalCoverage
