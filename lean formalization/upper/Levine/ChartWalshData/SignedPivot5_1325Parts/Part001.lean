import Levine.ChartWalshData.SignedPivot5_1325Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xa5]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1f2, fill 0x1e02⟩,
  ⟨fill 0x1d1, fill 0x2d01⟩,
  ⟨fill 0x8, fill 0x7f80⟩,
  ⟨fill 0x100, fill 0x7110⟩], [
  ⟨0, 1, fill 0x15a8⟩,
  ⟨0, 2, fill 0x1451⟩,
  ⟨0, 3, fill 0x15a8⟩,
  ⟨1, 2, fill 0x57a⟩,
  ⟨1, 3, fill 0x15a8⟩,
  ⟨2, 3, fill 0x112b⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1325


namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1325 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1325


namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 1) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1325


namespace Levine.ChartWalshPrice.SignedPivot5_1325

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 1325 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1325
