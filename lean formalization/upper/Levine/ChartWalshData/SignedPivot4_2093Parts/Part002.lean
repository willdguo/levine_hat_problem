import Levine.ChartWalshData.SignedPivot4_2093Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 16) && (lane 8 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2093


namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 2093 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns4 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_2093


namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1], [(7, 4), (6, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2], [(7, 6), (5, 6), (4, 6), (3, 2), (3, 0), (1, 2), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_2093


namespace Levine.ChartWalshPrice.SignedPivot4_2093

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2093) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2093
