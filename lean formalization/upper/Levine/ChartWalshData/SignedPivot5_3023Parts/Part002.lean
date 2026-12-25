import Levine.ChartWalshData.SignedPivot5_3023Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3023 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3023


namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3023 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3023


namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 2 0

def blocks := masks 9 2 [
  0xfd01a601a60051,
  0x1ea0176]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x162019100820102, fill 0x2702114162422642⟩,
  ⟨fill 0x71008201c80008, fill 0x540162423a847f80⟩,
  ⟨fill 0x1740188009c01a0, fill 0x39083b8003c84444⟩,
  ⟨fill 0x1c0011400000000, fill 0x4504384800000000⟩], [
  ⟨0, 1, fill 0x508c037c02e94445⟩,
  ⟨0, 2, fill 0x15500a0a229446a0⟩,
  ⟨0, 3, fill 0x6171097600000000⟩,
  ⟨1, 2, fill 0x91d2263066b⟩,
  ⟨1, 3, fill 0xa6100000000⟩,
  ⟨2, 3, fill 0x2553031700000000⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3023


namespace Levine.ChartWalshPrice.SignedPivot5_3023

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3023 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3023
