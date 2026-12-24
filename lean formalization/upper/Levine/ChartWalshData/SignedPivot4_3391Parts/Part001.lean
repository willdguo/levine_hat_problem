import Levine.ChartWalshData.SignedPivot4_3391Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_3391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 3391 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3391


namespace Levine.ChartWalshPrice.SignedPivot4_3391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 3391 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3391


namespace Levine.ChartWalshPrice.SignedPivot4_3391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x11]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x22, fill 0x6606⟩,
  ⟨fill 0x24, fill 0x7818⟩,
  ⟨fill 0xb1, fill 0x3401⟩], [
  ⟨0, 1, fill 0x3501⟩,
  ⟨0, 2, fill 0x7088⟩,
  ⟨1, 2, fill 0x6562⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3391


namespace Levine.ChartWalshPrice.SignedPivot4_3391

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 3391 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3391
