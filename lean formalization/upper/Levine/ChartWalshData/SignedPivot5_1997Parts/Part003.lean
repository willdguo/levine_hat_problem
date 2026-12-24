import Levine.ChartWalshData.SignedPivot5_1997Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 9 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 1997 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns5 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 6), (8, 5), (8, 2), (8, 1), (8, 0), (7, 8), (7, 6), (7, 4), (7, 2), (7, 0), (8, 7), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 6), (8, 5), (8, 2), (7, 8), (7, 6), (7, 4), (7, 2), (7, 1), (6, 5), (5, 6), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 6), (7, 8), (7, 6), (7, 5), (7, 4), (7, 1), (5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩,
  ⟨[0, 1, 3, 1, 0], [(8, 7), (8, 2), (6, 5), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1997) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1997
