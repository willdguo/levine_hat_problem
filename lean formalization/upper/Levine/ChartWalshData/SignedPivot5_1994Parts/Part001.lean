import Levine.ChartWalshData.SignedPivot5_1994Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_1994

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 0 0

def blocks := masks 9 0 [
  0xbb]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1b1, fill 0xb01⟩,
  ⟨fill 0xe4, fill 0x6108⟩,
  ⟨fill 0xb2, fill 0x7e02⟩,
  ⟨fill 0x1e0, fill 0x5f40⟩], [
  ⟨0, 1, fill 0x2314⟩,
  ⟨0, 2, fill 0x2314⟩,
  ⟨0, 3, fill 0x39e⟩,
  ⟨1, 2, fill 0x43f0⟩,
  ⟨1, 3, fill 0x4197⟩,
  ⟨2, 3, fill 0x4209⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1994


namespace Levine.ChartWalshPrice.SignedPivot5_1994

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1994 0 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1994


namespace Levine.ChartWalshPrice.SignedPivot5_1994

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 1) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1994


namespace Levine.ChartWalshPrice.SignedPivot5_1994

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 1994 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1994
