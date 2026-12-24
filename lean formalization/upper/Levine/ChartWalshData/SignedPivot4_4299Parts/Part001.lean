import Levine.ChartWalshData.SignedPivot4_4299Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 4 4299 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 4 4299 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 8 0 0

def blocks := masks 8 0 [
  0xdf]

def casesByBlock : System 3 :=
  ⟨![
  ⟨fill 0x82, fill 0x7422⟩,
  ⟨fill 0x9c, fill 0x15a8⟩,
  ⟨fill 0xa8, fill 0x6c84⟩], [
  ⟨0, 1, fill 0x2695⟩,
  ⟨0, 2, fill 0x6b9⟩,
  ⟨1, 2, fill 0x2633⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299


namespace Levine.ChartWalshPrice.SignedPivot4_4299

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 4299 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4299
