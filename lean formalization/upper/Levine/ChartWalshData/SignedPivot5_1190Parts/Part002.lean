import Levine.ChartWalshData.SignedPivot5_1190Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem valid : fastValid 5 1190 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1190


namespace Levine.ChartWalshPrice.SignedPivot5_1190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
theorem star_ok : pool.fast 5 1190 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1190


namespace Levine.ChartWalshPrice.SignedPivot5_1190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x19a0066]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1e40191, fill 0x2f080241⟩,
  ⟨fill 0x7201b2, fill 0x66023142⟩,
  ⟨fill 0x1100108, fill 0x54042b80⟩,
  ⟨fill 0x1800024, fill 0x57107848⟩], [
  ⟨0, 1, fill 0x45f10368⟩,
  ⟨0, 2, fill 0x46f2091a⟩,
  ⟨0, 3, fill 0xa72⟩,
  ⟨1, 2, fill 0x16f00a19⟩,
  ⟨1, 3, fill 0x118d0971⟩,
  ⟨2, 3, fill 0x303⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1190


namespace Levine.ChartWalshPrice.SignedPivot5_1190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1190 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1190
