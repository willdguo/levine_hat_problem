import Levine.ChartWalshData.SignedPivot5_2118Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2118 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2118


namespace Levine.ChartWalshPrice.SignedPivot5_2118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2118 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2118


namespace Levine.ChartWalshPrice.SignedPivot5_2118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xe5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x112, fill 0x1042⟩,
  ⟨fill 0xf1, fill 0x5e01⟩,
  ⟨fill 0xc8, fill 0x7480⟩,
  ⟨fill 0x1a0, fill 0x7c50⟩], [
  ⟨0, 1, fill 0x1458⟩,
  ⟨0, 2, fill 0x1458⟩,
  ⟨1, 2, fill 0x391a⟩,
  ⟨1, 3, fill 0x20e2⟩,
  ⟨2, 3, fill 0x94b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2118


namespace Levine.ChartWalshPrice.SignedPivot5_2118

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2118 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2118
