import Levine.ChartWalshData.SignedPivot5_3476Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3476


namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 3476 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3476


namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[2, 1, 3, 1, 2], [(6, 8), (6, 7), (6, 3), (0, 3)]⟩,
  ⟨[0, 1, 3, 1, 0], [(6, 8), (6, 5), (6, 4), (6, 2), (5, 4), (4, 5), (5, 4), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3476


namespace Levine.ChartWalshPrice.SignedPivot5_3476

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3476) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3476
