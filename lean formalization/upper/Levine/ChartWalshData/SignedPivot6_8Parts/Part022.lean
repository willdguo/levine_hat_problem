import Levine.ChartWalshData.SignedPivot6_8Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def checkPage := Symmetry.dispatch pageSteps (
  LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan
    pagePrices pivots guard address)

end Levine.ChartWalshPrice.SignedPivot6_8
