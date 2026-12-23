import Levine.ChartWalshData.SignedPivot5_3235Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3235 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3235


namespace Levine.ChartWalshPrice.SignedPivot5_3235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3235 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3235


namespace Levine.ChartWalshPrice.SignedPivot5_3235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x93]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x11, fill 0x5541⟩,
  ⟨fill 0xc2, fill 0x6142⟩,
  ⟨fill 0x100, fill 0x7800⟩], [
  ⟨0, 1, fill 0x7800⟩,
  ⟨0, 2, fill 0x604e⟩,
  ⟨1, 2, fill 0x504d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3235


namespace Levine.ChartWalshPrice.SignedPivot5_3235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3235 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3235
