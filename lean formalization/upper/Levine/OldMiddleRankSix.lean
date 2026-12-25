import Levine.MiddleRankIndex
import Levine.MiddleRankCosts
import Levine.MiddleRankData.Rows6_0
import Levine.Quotient.Archive.Dims6
import Levine.ChartWalshData.Parallel6_60
import Levine.ChartWalshData.Adaptive6_20
import Levine.ChartWalshData.Group6_165
import Levine.ChartWalshData.Group6_418
import Levine.ChartWalshData.Group6_535
import Levine.ChartWalshData.Group6_171
import Levine.ChartWalshData.Pivot6_112
import Levine.ChartWalshData.Pivot6_230
import Levine.ChartWalshData.Pivot6_253
import Levine.ChartWalshData.Pivot6_258
import Levine.ChartWalshData.Pivot6_587
import Levine.ChartWalshData.Pivot6_78
import Levine.ChartWalshData.PivotBatch6_509
import Levine.ChartWalshData.Polar6_350
import Levine.ChartWalshData.Polar6_466
import Levine.LocalDoubleData.R6Batch1
import Levine.LocalDoubleData.R6Batch2
import Levine.LocalDoubleData.R6Batch3
import Levine.LocalDoubleData.R6Batch4
import Levine.LocalDoubleData.R6Batch5
import Levine.LocalDoubleData.R6Batch6
import Levine.LocalDoubleData.R6Batch7
import Levine.LocalDoubleData.R6Batch8
import Levine.LocalDoubleData.R6Batch9
import Levine.LocalDoubleData.R6Batch10
import Levine.LocalDoubleData.R6K7
import Levine.LocalDoubleData.R6K12
import Levine.LocalDoubleData.R6K94
import Levine.LocalDoubleData.R6K103
import Levine.LocalDoubleData.R6K107
import Levine.LocalDoubleData.R6K125
import Levine.LocalDoubleData.R6K290
import Levine.LocalDoubleData.R6K297
import Levine.LocalDoubleData.R6K436
import Levine.LocalDoubleData.R6K474
import Levine.LocalDoubleData.R6K479
import Levine.OldMiddleRankSixMasks

/-! Exact rank-six arms of the previously selected middle-rank evidence,
isolated from unrelated rank-four and rank-five proofs. -/
namespace Levine.OldMiddleRankSix
open SpaceCensus PhysicalChartRanks MiddleRankIndex LocalDoubleCut
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def walshSix : Verified 6 := Verified.ofList [
      Verified.single ChartWalshPrice.Adaptive.checked6_20,
      Verified.single ChartWalshPrice.Adaptive.checked6_165,
      Verified.single ChartWalshPrice.Adaptive.checked6_220,
      Verified.single ChartWalshPrice.Adaptive.checked6_303,
      Verified.single ChartWalshPrice.Adaptive.checked6_385,
      Verified.single ChartWalshPrice.Adaptive.checked6_418,
      Verified.single ChartWalshPrice.Adaptive.checked6_480,
      Verified.single ChartWalshPrice.Adaptive.checked6_542,
      Verified.single ChartWalshPrice.Adaptive.checked6_599,
      Verified.single ChartWalshPrice.Adaptive.checked6_535,
      Verified.single ChartWalshPrice.Adaptive.checked6_379,
      Verified.single ChartWalshPrice.Adaptive.checked6_171]
private def pivotSix : Verified 6 := Verified.ofList [
      Verified.single ChartWalshPrice.Pivot6_112.checked,
      Verified.single ChartWalshPrice.Pivot6_230.checked,
      Verified.single ChartWalshPrice.Pivot6_253.checked,
      Verified.single ChartWalshPrice.Pivot6_258.checked,
      Verified.single ChartWalshPrice.Pivot6_587.checked,
      Verified.single ChartWalshPrice.Pivot6_78.checked,
      Verified.single ChartWalshPrice.Pivot6_509.checked,
      Verified.single ChartWalshPrice.Pivot6_481.checked,
      Verified.single ChartWalshPrice.Pivot6_120.checked,
      Verified.single ChartWalshPrice.Polar6_350.checked,
      Verified.single ChartWalshPrice.Polar6_466.checked]
private def localSix : Verified 6 := Verified.ofList [
      Verified.single R6K7.result,
      Verified.single R6K12.result,
      Verified.single R6K29.result,
      Verified.single R6K31.result,
      Verified.single R6K50.result,
      Verified.single R6K72.result,
      Verified.single R6K94.result,
      Verified.single R6K103.result,
      Verified.single R6K107.result,
      Verified.single R6K122.result,
      Verified.single R6K123.result,
      Verified.single R6K125.result,
      Verified.single R6K139.result,
      Verified.single R6K146.result,
      Verified.single R6K178.result,
      Verified.single R6K290.result,
      Verified.single R6K297.result,
      Verified.single R6K360.result,
      Verified.single R6K390.result,
      Verified.single R6K436.result,
      Verified.single R6K462.result,
      Verified.single R6K474.result,
      Verified.single R6K479.result,
      Verified.single R6K521.result,
      Verified.single R6K641.result]
private def costsSix : Verified 6 := Verified.ofReceipts MiddleRankCosts.rows6_0 (by
  intro k good
  obtain ⟨w, mem, eq⟩ := List.any_eq_true.mp good
  have index : w.1 = k.val := beq_iff_eq.mp eq
  have pass := List.all_eq_true.mp MiddleRankCosts.rows6_0_checked w mem
  rw [index] at pass
  intro n
  exact @MiddleRankCosts.checked 6 k.val (Archive.dims6 k.val (Nat.zero_le _) k.isLt) w.2 pass n)

def index : Verified 6 := Verified.ofList [walshSix, costsSix,
  Verified.single ChartWalshPrice.Parallel6_60.checked, pivotSix, localSix]

theorem index_bits : index.bits = oldMask := by decide +kernel
theorem checked (k : Fin (Archive.count 6)) (h : oldMask.testBit k.val = true) :
    Checked (Archive.basis 6 k.val) :=
  index.sound k (by simpa only [index_bits] using h)

end Levine.OldMiddleRankSix
