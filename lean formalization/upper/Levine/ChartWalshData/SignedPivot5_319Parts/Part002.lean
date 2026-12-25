import Levine.ChartWalshData.SignedPivot5_319Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 319 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_319


namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 319 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_319


namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x9a]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1f1, fill 0x4701⟩,
  ⟨fill 0x64, fill 0x7808⟩,
  ⟨fill 0x52, fill 0x6602⟩,
  ⟨fill 0x100, fill 0x1120⟩], [
  ⟨0, 1, fill 0x6206⟩,
  ⟨0, 2, fill 0x6164⟩,
  ⟨1, 2, fill 0x5264⟩,
  ⟨2, 3, fill 0x118d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_319


namespace Levine.ChartWalshPrice.SignedPivot5_319

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 319 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_319
