import Levine.ChartWalshData.SignedPivot4_1665Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 64) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 1665 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1, 0, 3, 1, 3, 0, 1], [(7, 5), (7, 1), (7, 0), (6, 7), (6, 4), (6, 1), (5, 7), (5, 4), (5, 0), (7, 5), (2, 1), (2, 0), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3], [(5, 7), (5, 4), (5, 1), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 5), (7, 3), (7, 2), (6, 5), (6, 3), (6, 2), (1, 3), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1665) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1665
