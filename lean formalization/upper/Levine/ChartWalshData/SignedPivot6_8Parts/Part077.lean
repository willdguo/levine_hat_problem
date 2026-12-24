import Levine.LocalDoubleSixGroupedStacked
import Levine.ChartWalshData.SignedPivot6_8Parts.Part076

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem ok16 :
    LocalDoubleCut.SixFrameProposal.test rotation6 8 frames16 entry16
      (pool.extend plan 16) guard 16 = true := by
  have checked :
      LocalDoubleCut.SixFrameProposal.groupedTest rotation6 8
        (LocalDoubleCut.Six.GroupedStacked.group 4 frames16) entry16
        (pool.extend plan 16) guard 16 = true := by kernel_check_true
  simpa only [LocalDoubleCut.SixFrameProposal.test_group_eq] using checked

end Levine.ChartWalshPrice.SignedPivot6_8
