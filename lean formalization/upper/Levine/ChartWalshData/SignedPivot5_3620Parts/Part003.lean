import Levine.ChartWalshData.SignedPivot5_3620Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 32) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3620


namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 3620 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3620


namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (6, 8), (6, 7), (7, 6), (2, 3), (1, 3)]⟩,
  ⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(8, 7), (8, 6), (7, 8), (7, 6), (8, 7), (6, 8), (6, 7), (7, 6), (2, 3), (0, 3)]⟩,
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 7), (7, 8), (7, 6), (8, 7), (1, 3), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3620


namespace Levine.ChartWalshPrice.SignedPivot5_3620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3620) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3620
