import Levine.ChartWalshData.SignedPivot5_3163Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3163 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3163


namespace Levine.ChartWalshPrice.SignedPivot5_3163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3163 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3163


namespace Levine.ChartWalshPrice.SignedPivot5_3163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x193,
  0x48]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x191, fill 0x7141⟩,
  ⟨fill 0x114, fill 0x5848⟩,
  ⟨fill 0x82, fill 0x6242⟩,
  ⟨fill 0x1c8, fill 0x5aa0⟩], [
  ⟨0, 1, fill 0x2c64⟩,
  ⟨0, 2, fill 0x1244⟩,
  ⟨0, 3, fill 0xa0a⟩,
  ⟨1, 2, fill 0x3465⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3163


namespace Levine.ChartWalshPrice.SignedPivot5_3163

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3163 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3163
