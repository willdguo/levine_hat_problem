import Levine.ChartWalshData.SignedPivot6_272Parts.Part001

namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem noGraph : casesByBlock.test 6 272 2 blocks = true := by kernel_check_true


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_272


namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def guard (a b : ℕ) := decide (a < 4) && (lane 10 a blocks == b)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_272


namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 6 272 guard :=
  LocalDoubleCut.Polar.Batch.safe patterns6 casesByBlock noGraph


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_272


namespace Levine.ChartWalshPrice.SignedPivot6_272

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot6_272
