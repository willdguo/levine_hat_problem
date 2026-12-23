import Levine.ChartWalshData.SignedPivot6_172Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 1) && (lane 10 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 6 172 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 172) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_172
