import Levine.ChartWalshData.SignedPivot5_2448Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2448 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2448 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 3 0

def blocks := masks 9 3 [
  0x1b901f401e1009400d300a301820092,
  0x1b900e4004400440034]

def casesByBlock : System 5 :=
  ⟨![
  ⟨fill 0x720031007200fa01110031003100b1, fill 0x6702550167023a821141550155017701⟩,
  ⟨fill 0x164000801e400b10008000800080008, fill 0x3d087f801f0877017f807f807f807f80⟩,
  ⟨fill 0x880164003101ec01e401e401800164, fill 0x5d803d08550160881f081f0866103d08⟩,
  ⟨fill 0x1800000000001b001a001e401b0, fill 0x661000000000664466401f086644⟩,
  ⟨fill 0x1c0000000000140, fill 0x6720000000004520⟩], [
  ⟨0, 1, fill 0x49d00a1c51d160cc0000055005500000⟩,
  ⟨0, 2, fill 0x291c4c8013b8624103404392078a4724⟩,
  ⟨0, 3, fill 0x7c4000000000000079a43820000⟩,
  ⟨0, 4, fill 0x138e000000000514⟩,
  ⟨1, 2, fill 0x6167426743c222b20000635006030000⟩,
  ⟨1, 3, fill 0x61363500000⟩,
  ⟨1, 4, fill 0x1801000000000a0f⟩,
  ⟨2, 3, fill 0x7c40000000020e3238123810793⟩,
  ⟨2, 4, fill 0x2987000000004994⟩,
  ⟨3, 4, fill 0x793⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448


namespace Levine.ChartWalshPrice.SignedPivot5_2448

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2448 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2448
