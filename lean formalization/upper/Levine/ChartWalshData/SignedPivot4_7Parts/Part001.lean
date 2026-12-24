import Levine.ChartWalshData.SignedPivot4_7Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot4_7

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 4 7 5 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_7


namespace Levine.ChartWalshPrice.SignedPivot4_7

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 32) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_7


namespace Levine.ChartWalshPrice.SignedPivot4_7

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 7 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_7


namespace Levine.ChartWalshPrice.SignedPivot4_7

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1, 2, 1, 3, 1, 2], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[0], [(6, 5), (5, 6), (6, 5), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 0, 2], [(6, 4), (4, 6), (6, 4), (2, 0), (1, 3), (0, 2), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_7
