import Levine.ChartWalshData.SignedPivot4_2838Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2838 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2838


namespace Levine.ChartWalshPrice.SignedPivot4_2838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2838 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2838


namespace Levine.ChartWalshPrice.SignedPivot4_2838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  ]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb1, fill 0x7701⟩,
  ⟨fill 0xe2, fill 0x4502⟩,
  ⟨fill 0xf4, fill 0x5b08⟩,
  ⟨fill 0xc0, fill 0x2304⟩], [
  ⟨0, 2, fill 0x2476⟩,
  ⟨0, 3, fill 0x140a⟩,
  ⟨1, 2, fill 0x7e1⟩,
  ⟨1, 3, fill 0x7e1⟩,
  ⟨2, 3, fill 0x31e3⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2838


namespace Levine.ChartWalshPrice.SignedPivot4_2838

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2838 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2838
