import Levine.ChartWalshData.SignedPivot3_630Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot3_630

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 7 3 0

def blocks := masks 7 3 [
  0xf001a004100550066006600720042,
  0x5a007b005b00380054]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x590059002200190011001100590021, fill 0x4a814a8167222ac1554155414a815411⟩,
  ⟨fill 0x2a003c0034002a0022002a00340008, fill 0x18a206a8792818a2672218a279287f80⟩,
  ⟨fill 0x3c002a0008003c00340068002a0034, fill 0x6a818a27f8006a879281e8418a27928⟩,
  ⟨fill 0x3c00000052, fill 0x6a800000632⟩], [
  ⟨0, 1, fill 0x2a808a20b9502a8113c142008a21116⟩,
  ⟨0, 2, fill 0x8a202a8093d08a20536140a482c1586⟩,
  ⟨0, 3, fill 0x142000000000⟩,
  ⟨1, 2, fill 0xa810a9103370a811505168848811420⟩,
  ⟨1, 3, fill 0x128500000039⟩,
  ⟨2, 3, fill 0x48300000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_630


namespace Levine.ChartWalshPrice.SignedPivot3_630

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 3 630 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_630


namespace Levine.ChartWalshPrice.SignedPivot3_630

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def blockGate (a b : ℕ) := decide (a < 8) && (lane 7 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_630


namespace Levine.ChartWalshPrice.SignedPivot3_630

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem blockGate_ok : Pivot.Spaces.Safe 3 630 blockGate :=
  LocalDoubleCut.Polar.Batch.safe patterns3 casesByBlock noGraph




end Representatives

end Levine.ChartWalshPrice.SignedPivot3_630
