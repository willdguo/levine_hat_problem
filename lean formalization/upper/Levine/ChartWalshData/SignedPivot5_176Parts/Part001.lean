import Levine.ChartWalshData.SignedPivot5_176Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0x172]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0xb1, fill 0x5041⟩,
  ⟨fill 0x124, fill 0x7248⟩,
  ⟨fill 0x88, fill 0x7a80⟩,
  ⟨fill 0x140, fill 0xa60⟩], [
  ⟨0, 1, fill 0x10f4⟩,
  ⟨0, 2, fill 0x125c⟩,
  ⟨0, 3, fill 0x125c⟩,
  ⟨1, 2, fill 0x1221⟩,
  ⟨1, 3, fill 0x2d5⟩,
  ⟨2, 3, fill 0x125c⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_176


namespace Levine.ChartWalshPrice.SignedPivot5_176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 176 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_176


namespace Levine.ChartWalshPrice.SignedPivot5_176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 1) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_176


namespace Levine.ChartWalshPrice.SignedPivot5_176

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 176 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_176
