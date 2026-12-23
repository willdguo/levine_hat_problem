import Levine.ChartWalshData.SignedPivot5_1996Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot5_1996

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 5 1996 3 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1996


namespace Levine.ChartWalshPrice.SignedPivot5_1996

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 8) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1996


namespace Levine.ChartWalshPrice.SignedPivot5_1996

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 1996 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1996


namespace Levine.ChartWalshPrice.SignedPivot5_1996

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0], [(8, 7), (8, 5), (8, 2), (6, 5), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1996
