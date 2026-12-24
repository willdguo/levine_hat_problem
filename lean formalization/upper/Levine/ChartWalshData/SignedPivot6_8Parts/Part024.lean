import Levine.LocalDoubleSixGroupedStacked
import Levine.ChartWalshData.SignedPivot6_8Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page1 : Segment checkPage 1 2 := by
  have checked : Segment (Symmetry.dispatch pageSteps
      (LocalDoubleCut.Six.Page.Permuted.groupedTest grid4.rotate columns layout scheme lastPlan
        pagePrices (fun y => LocalDoubleCut.Six.GroupedStacked.group 6 (pivots y)) guard address)) 1 2 :=
    @segment _ 1 1 (by kernel_check_true)
  simpa only [checkPage,LocalDoubleCut.Six.Page.Permuted.test_group_eq] using checked

end Levine.ChartWalshPrice.SignedPivot6_8
