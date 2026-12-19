import Levine.MiddleRankIndex
import Levine.LocalDoublePolarData.R4Batch1
import Levine.LocalDoublePolarData.R4Batch2
import Levine.LocalDoublePolarData.R4Batch3
import Levine.LocalDoublePolarData.R4Batch4
import Levine.LocalDoublePolarData.R4Batch5
import Levine.LocalDoublePolarData.R4Batch6
import Levine.LocalDoublePolarData.R4Batch7
import Levine.LocalDoublePolarData.R4Batch8
import Levine.LocalDoublePolarData.R4Batch9
import Levine.LocalDoublePolarData.R4Batch10
import Levine.LocalDoublePolarData.R4Batch11
import Levine.LocalDoublePolarData.R4Batch12

/-! Union of the verified singleton indices for each rank. Only the
corresponding proof can introduce a bit into this lookup table. -/
namespace Levine.LocalDoubleCut.Polar

open MiddleRankIndex PhysicalChartRanks SpaceCensus

private def group4_0 : Verified 4 := Verified.ofList [
    Verified.single R4K528.result,
    Verified.single R4K648.result,
    Verified.single R4K680.result,
    Verified.single R4K1128.result,
    Verified.single R4K1140.result,
    Verified.single R4K1150.result,
    Verified.single R4K1178.result,
    Verified.single R4K1260.result,
    Verified.single R4K1345.result,
    Verified.single R4K1348.result,
    Verified.single R4K1400.result,
    Verified.single R4K1495.result,
    Verified.single R4K1669.result,
    Verified.single R4K1686.result,
    Verified.single R4K1705.result,
    Verified.single R4K1915.result,
    Verified.single R4K1920.result,
    Verified.single R4K2457.result,
    Verified.single R4K2513.result,
    Verified.single R4K2618.result,
    Verified.single R4K2635.result,
    Verified.single R4K2714.result,
    Verified.single R4K3108.result,
    Verified.single R4K3111.result,
    Verified.single R4K3158.result,
    Verified.single R4K3197.result,
    Verified.single R4K3206.result,
    Verified.single R4K3231.result,
    Verified.single R4K3247.result,
    Verified.single R4K3260.result,
    Verified.single R4K3388.result,
    Verified.single R4K3436.result,
    Verified.single R4K3695.result,
    Verified.single R4K3710.result,
    Verified.single R4K3718.result,
    Verified.single R4K3729.result,
    Verified.single R4K3743.result,
    Verified.single R4K3791.result,
    Verified.single R4K3812.result,
    Verified.single R4K3867.result,
    Verified.single R4K3946.result,
    Verified.single R4K3958.result,
    Verified.single R4K4073.result,
    Verified.single R4K4133.result,
    Verified.single R4K4255.result,
    Verified.single R4K4271.result,
    Verified.single R4K4272.result,
    Verified.single R4K4283.result,
    Verified.single R4K4359.result,
    Verified.single R4K4360.result,
    Verified.single R4K4370.result,
    Verified.single R4K4372.result,
    Verified.single R4K4376.result,
    Verified.single R4K4390.result,
    Verified.single R4K4391.result,
    Verified.single R4K4399.result,
    Verified.single R4K4402.result,
    Verified.single R4K4445.result,
    Verified.single R4K4457.result,
    Verified.single R4K4460.result,
    Verified.single R4K4501.result,
    Verified.single R4K4517.result,
    Verified.single R4K4565.result,
    Verified.single R4K4568.result]

private def group4_64 : Verified 4 := Verified.ofList [
    Verified.single R4K4579.result,
    Verified.single R4K4588.result,
    Verified.single R4K5032.result,
    Verified.single R4K5205.result,
    Verified.single R4K5209.result,
    Verified.single R4K5291.result,
    Verified.single R4K5313.result,
    Verified.single R4K5328.result,
    Verified.single R4K5407.result,
    Verified.single R4K5452.result,
    Verified.single R4K5465.result,
    Verified.single R4K5550.result,
    Verified.single R4K5554.result,
    Verified.single R4K5556.result,
    Verified.single R4K5577.result,
    Verified.single R4K5581.result,
    Verified.single R4K5592.result,
    Verified.single R4K5601.result,
    Verified.single R4K5605.result,
    Verified.single R4K5611.result,
    Verified.single R4K5702.result,
    Verified.single R4K5706.result,
    Verified.single R4K5806.result,
    Verified.single R4K5888.result]

private def index : (r : ℕ) → Verified r
  | 4 => Verified.ofList [
      group4_0,
      group4_64]
  | r => Verified.empty r

def selected (r k : ℕ) : Bool := (index r).bits.testBit k

theorem checked_of_selected {r : ℕ} (k : Fin (Archive.count r)) (h : selected r k.val = true) :
    Checked (Archive.basis r k.val) :=
  (index r).sound k h

end Levine.LocalDoubleCut.Polar
