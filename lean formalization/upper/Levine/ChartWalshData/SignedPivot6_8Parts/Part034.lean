import Levine.ChartWalshData.SignedPivot6_8Literals.Page021.Combine
import Levine.ChartWalshData.SignedPivot6_8Parts.Part033

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem page21 : Segment checkPage 21 22 := by
  change Segment (Symmetry.dispatch pageSteps
    (LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan pagePrices pivots guard address)) 21 22
  apply LocalDoubleCut.Six.Page.Permuted.Literals.segment_of_head_tail
  · exact Page021.head_ok
  · exact @segment _ 22 0 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_8
