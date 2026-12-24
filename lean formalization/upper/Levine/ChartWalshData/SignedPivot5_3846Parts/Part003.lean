import Levine.ChartWalshData.SignedPivot5_3846Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 4) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 3846 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(8, 5), (7, 8), (7, 6), (7, 5), (7, 3), (6, 5), (4, 8), (4, 6), (4, 0), (2, 3), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3846) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3846
