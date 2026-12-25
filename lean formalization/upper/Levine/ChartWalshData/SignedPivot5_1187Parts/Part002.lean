import Levine.ChartWalshData.SignedPivot5_1187Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1187

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1187 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1187


namespace Levine.ChartWalshPrice.SignedPivot5_1187

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1187 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1187


namespace Levine.ChartWalshPrice.SignedPivot5_1187

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0x1e501e501c300d3]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x720072005101f1, fill 0x6602660255011221⟩,
  ⟨fill 0x51005100e400e4, fill 0x550155017b087b08⟩,
  ⟨fill 0xe400e4018000b0, fill 0x7b087b0847100324⟩], [
  ⟨0, 1, fill 0x4398439807b00334⟩,
  ⟨0, 2, fill 0x45f145f1138a138a⟩,
  ⟨1, 2, fill 0x46f246f215c31273⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1187


namespace Levine.ChartWalshPrice.SignedPivot5_1187

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1187 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1187
