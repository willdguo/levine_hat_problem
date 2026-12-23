import Levine.ChartWalshData.SignedPivot5_1999Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1999 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1999


namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1999 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1999


namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xa5]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0xb2, fill 0x5622⟩,
  ⟨fill 0x171, fill 0x1a01⟩,
  ⟨fill 0x24, fill 0x7828⟩], [
  ⟨0, 1, fill 0x19f8⟩,
  ⟨0, 2, fill 0x1ac1⟩,
  ⟨1, 2, fill 0x13f2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1999


namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1999 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1999
