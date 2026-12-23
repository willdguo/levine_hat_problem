import Levine.ChartWalshData.SignedPivot6_444CompactParts.Setup005

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem step_ok : pageSteps.all (Symmetry.PageMove.valid 444 layout scheme) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_444

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def checkPage := Symmetry.dispatch pageSteps (
  LocalDoubleCut.Six.Page.stackedTest grid4.rotate columns layout scheme lastPlan
    pagePrices pivots guard address)

end Levine.ChartWalshPrice.SignedPivot6_444
