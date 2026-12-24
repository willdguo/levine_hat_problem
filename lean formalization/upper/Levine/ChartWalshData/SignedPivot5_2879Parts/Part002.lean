import Levine.ChartWalshData.SignedPivot5_2879Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_2879

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 2879 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2879


namespace Levine.ChartWalshPrice.SignedPivot5_2879

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 2879 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2879


namespace Levine.ChartWalshPrice.SignedPivot5_2879

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xfb]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x1d1, fill 0x4a01⟩,
  ⟨fill 0x1f4, fill 0x6708⟩,
  ⟨fill 0x1e2, fill 0x7902⟩], [
  ⟨0, 1, fill 0x4906⟩,
  ⟨0, 2, fill 0x4338⟩,
  ⟨1, 2, fill 0x4ab5⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2879


namespace Levine.ChartWalshPrice.SignedPivot5_2879

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 2879 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2879
