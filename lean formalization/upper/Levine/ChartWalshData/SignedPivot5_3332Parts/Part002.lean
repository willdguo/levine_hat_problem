import Levine.ChartWalshData.SignedPivot5_3332Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_3332

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 3332 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3332


namespace Levine.ChartWalshPrice.SignedPivot5_3332

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 3332 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3332


namespace Levine.ChartWalshPrice.SignedPivot5_3332

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x1e6]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x11, fill 0x5541⟩,
  ⟨fill 0x82, fill 0x4642⟩,
  ⟨fill 0x188, fill 0x1f80⟩], [
  ⟨0, 1, fill 0x794⟩,
  ⟨0, 2, fill 0x66a⟩,
  ⟨1, 2, fill 0x57d⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3332


namespace Levine.ChartWalshPrice.SignedPivot5_3332

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 3332 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3332
