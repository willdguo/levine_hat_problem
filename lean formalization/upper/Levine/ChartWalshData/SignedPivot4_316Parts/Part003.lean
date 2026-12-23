import Levine.ChartWalshData.SignedPivot4_316Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 64) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 316 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 0)]⟩,
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 316) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_316
