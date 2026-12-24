import Levine.ChartWalshData.SignedPivot5_394Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_394

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1470076,
  0x7b014a]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b900b1, fill 0x6cc15041⟩,
  ⟨fill 0xda0192, fill 0x1c822062⟩,
  ⟨fill 0x9801d0, fill 0x7a844664⟩,
  ⟨fill 0x24, fill 0x7868⟩], [
  ⟨0, 1, fill 0x30b4407c⟩,
  ⟨0, 2, fill 0x15aa10e8⟩,
  ⟨1, 2, fill 0x25a960c8⟩,
  ⟨2, 3, fill 0x3003⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_394


namespace Levine.ChartWalshPrice.SignedPivot5_394

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 394 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_394


namespace Levine.ChartWalshPrice.SignedPivot5_394

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 2) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_394


namespace Levine.ChartWalshPrice.SignedPivot5_394

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 394 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_394
