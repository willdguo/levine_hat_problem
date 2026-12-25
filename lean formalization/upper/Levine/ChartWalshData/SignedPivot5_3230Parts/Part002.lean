import Levine.ChartWalshData.SignedPivot5_3230Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3230

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3230 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3230


namespace Levine.ChartWalshPrice.SignedPivot5_3230

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3230 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3230


namespace Levine.ChartWalshPrice.SignedPivot5_3230

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x81,
  0x1b2]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x74, fill 0x7908⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x62, fill 0x6702⟩,
  ⟨fill 0x1b1, fill 0x3301⟩], [
  ⟨0, 2, fill 0x13a1⟩,
  ⟨0, 3, fill 0xba0⟩,
  ⟨1, 3, fill 0xc0a⟩,
  ⟨2, 3, fill 0x15a0⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3230


namespace Levine.ChartWalshPrice.SignedPivot5_3230

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3230 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3230
