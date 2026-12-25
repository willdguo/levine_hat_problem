import Levine.ChartWalshData.SignedPivot5_3138Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3138 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3138


namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3138 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3138


namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x155,
  0x1ea]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x162, fill 0x1302⟩,
  ⟨fill 0x17c, fill 0x7288⟩,
  ⟨fill 0x140, fill 0x7520⟩], [
  ⟨0, 1, fill 0x3171⟩,
  ⟨0, 2, fill 0x3258⟩,
  ⟨1, 2, fill 0x1343⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3138


namespace Levine.ChartWalshPrice.SignedPivot5_3138

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3138 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3138
