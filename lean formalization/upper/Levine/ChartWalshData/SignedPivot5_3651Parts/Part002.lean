import Levine.ChartWalshData.SignedPivot5_3651Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3651

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3651 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3651


namespace Levine.ChartWalshPrice.SignedPivot5_3651

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3651 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3651


namespace Levine.ChartWalshPrice.SignedPivot5_3651

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1ba]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x1b4, fill 0x2828⟩,
  ⟨fill 0x22, fill 0x6622⟩,
  ⟨fill 0x88, fill 0x6a80⟩], [
  ⟨0, 1, fill 0x2b84⟩,
  ⟨0, 2, fill 0x2326⟩,
  ⟨1, 2, fill 0x2828⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3651


namespace Levine.ChartWalshPrice.SignedPivot5_3651

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3651 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3651
