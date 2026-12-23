import Levine.ChartWalshData.SignedPivot4_2908Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_2908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 2908 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2908


namespace Levine.ChartWalshPrice.SignedPivot4_2908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 2908 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2908


namespace Levine.ChartWalshPrice.SignedPivot4_2908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0x76]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x31, fill 0x5521⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x74, fill 0x7928⟩], [
  ⟨0, 1, fill 0x92e⟩,
  ⟨0, 2, fill 0xdd2⟩,
  ⟨1, 2, fill 0x525⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2908


namespace Levine.ChartWalshPrice.SignedPivot4_2908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 2908 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2908
