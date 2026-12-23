import Levine.ChartWalshData.SignedPivot4_1482Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 1482 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 1482 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xc6]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5501⟩,
  ⟨fill 0x72, fill 0x6f22⟩,
  ⟨fill 0xc0, fill 0x7810⟩], [
  ⟨0, 1, fill 0x58d8⟩,
  ⟨0, 2, fill 0x4982⟩,
  ⟨1, 2, fill 0x5189⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482


namespace Levine.ChartWalshPrice.SignedPivot4_1482

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 1482 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1482
