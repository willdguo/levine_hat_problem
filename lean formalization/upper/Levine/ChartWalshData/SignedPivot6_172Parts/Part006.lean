import Levine.ChartWalshData.SignedPivot6_172Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def checkPage := Symmetry.dispatch pageSteps
  (Pages.checkOrGuard 6 8 grid4.rotate layout scheme lastPlan pagePrices guard address)

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page0 : Segment checkPage 0 1 :=
  @segment _ 0 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page1 : Segment checkPage 1 2 :=
  @segment _ 1 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_172


namespace Levine.ChartWalshPrice.SignedPivot6_172

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem page2 : Segment checkPage 2 3 :=
  @segment _ 2 1 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_172
