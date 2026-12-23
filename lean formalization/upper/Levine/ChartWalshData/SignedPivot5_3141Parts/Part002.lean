import Levine.ChartWalshData.SignedPivot5_3141Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3141 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3141


namespace Levine.ChartWalshPrice.SignedPivot5_3141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3141 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3141


namespace Levine.ChartWalshPrice.SignedPivot5_3141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1650055]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x620082, fill 0x67026442⟩,
  ⟨fill 0x1f10011, fill 0x2e015541⟩,
  ⟨fill 0x1c00100, fill 0x7b047800⟩], [
  ⟨0, 1, fill 0xb9c7800⟩,
  ⟨0, 2, fill 0xee1506d⟩,
  ⟨1, 2, fill 0x7aa606e⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3141


namespace Levine.ChartWalshPrice.SignedPivot5_3141

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3141 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3141
