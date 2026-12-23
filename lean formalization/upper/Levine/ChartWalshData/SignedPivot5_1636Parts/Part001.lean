import Levine.ChartWalshData.SignedPivot5_1636Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_1636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1636 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1636


namespace Levine.ChartWalshPrice.SignedPivot5_1636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1636 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1636


namespace Levine.ChartWalshPrice.SignedPivot5_1636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1c5]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x192, fill 0x4a42⟩,
  ⟨fill 0x51, fill 0x5441⟩,
  ⟨fill 0x148, fill 0x5680⟩], [
  ⟨0, 1, fill 0x46a0⟩,
  ⟨0, 2, fill 0x4479⟩,
  ⟨1, 2, fill 0x4252⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1636


namespace Levine.ChartWalshPrice.SignedPivot5_1636

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1636 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1636
