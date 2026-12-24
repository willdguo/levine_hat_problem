import Levine.OldMiddleRankSixMasks
import Levine.MarkedCensusPredicate
import Levine.SmallCutTests
import Levine.Quotient.CensusBoolean

/-! Compact rank-six arithmetic, independent of the old and new chart
receipts. Coverage is conditional on checked indices, never the literal
masks alone. -/
namespace Levine.RankSixConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex
open OldMiddleRankSix
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def base (k : ℕ) : Bool :=
  PhysicalCuts.remaining 6 k && !SmallCutTests.selected 6 k

theorem base_eq (k : Fin (Archive.count 6)) :
    MarkedCensus.remaining 6 k.val = base k.val := by
  simp [base, MarkedCensus.remaining, MarkedCensus.marked, MarkedCensus.choice,
    CertifiedCensus.remaining, IncidenceCensus.remaining, IncidenceCensus.shortCut,
    IncidenceCensus.weightedStar, SmallCutTests.rows6 k.val (Nat.zero_le _) k.isLt]

private def rowTest (k : ℕ) : Bool :=
  (base k && !oldMask.testBit k) == openMask.testBit k

private theorem rowTests :
    (List.range (Archive.count 6)).all rowTest = true := by kernel_check_true

theorem residual_eq (k : Fin (Archive.count 6)) :
    (base k.val && !oldMask.testBit k.val) = openMask.testBit k.val := by
  have h := List.all_eq_true.mp rowTests k.val (List.mem_range.mpr k.isLt)
  exact beq_iff_eq.mp h

def remaining (new : Verified 6) (k : ℕ) : Bool :=
  openMask.testBit k && !new.bits.testBit k

theorem checked (old : Verified 6) (oldEq : old.bits = oldMask)
    (new : Verified 6) (k : Fin (Archive.count 6))
    (keep : MarkedCensus.remaining 6 k.val = true)
    (rest : remaining new k.val = true → Checked (Archive.basis 6 k.val)) :
    Checked (Archive.basis 6 k.val) := by
  by_cases ho : oldMask.testBit k.val = true
  · exact old.sound k (by simpa only [oldEq] using ho)
  by_cases hn : new.bits.testBit k.val = true
  · exact new.sound k hn
  have hb : base k.val = true := (base_eq k).symm.trans keep
  have hop : openMask.testBit k.val = true := by
    rw [← residual_eq k]
    simp [hb, ho]
  exact rest (by simp [remaining, hop, hn])

end Levine.RankSixConditionalCoverage
