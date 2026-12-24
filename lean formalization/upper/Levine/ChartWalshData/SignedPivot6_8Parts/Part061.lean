import Levine.ChartWalshData.SignedPivot6_8Literals.Page079.Combine
import Levine.ChartWalshData.SignedPivot6_8Parts.Part060

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem page79 : Segment checkPage 79 104 := by
  change Segment (Symmetry.dispatch pageSteps
    (LocalDoubleCut.Six.Page.Permuted.test grid4.rotate columns layout scheme lastPlan pagePrices pivots guard address)) 79 104
  apply LocalDoubleCut.Six.Page.Permuted.Literals.segment_of_head_tail
  · exact Page079.head_ok
  · exact @segment _ 80 24 (by kernel_check_true)

end Levine.ChartWalshPrice.SignedPivot6_8
