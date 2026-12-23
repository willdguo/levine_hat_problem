import Levine.ChartWalshData.SignedPivot5_243Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_243

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def fill := widen 9 1 0

def blocks := masks 9 1 [
  0x1a501a1]

def casesByBlock : System 4 :=
  ⟨![
  ⟨fill 0x1d201d2, fill 0x4b024b02⟩,
  ⟨fill 0x710164, fill 0x55015208⟩,
  ⟨fill 0xa00008, fill 0x7107f80⟩,
  ⟨fill 0x71, fill 0x5501⟩], [
  ⟨0, 1, fill 0x79051b1⟩,
  ⟨0, 2, fill 0x45891438⟩,
  ⟨0, 3, fill 0x46a0⟩,
  ⟨1, 2, fill 0x43a20000⟩,
  ⟨1, 3, fill 0x43a2⟩]⟩


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_243


namespace Levine.ChartWalshPrice.SignedPivot5_243

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 243 1 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_243


namespace Levine.ChartWalshPrice.SignedPivot5_243

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 2) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_243


namespace Levine.ChartWalshPrice.SignedPivot5_243

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 243 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_243
