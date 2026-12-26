import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Scores
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.ValidPrices
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.AllLifts

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 242) :=
  Pivot.Parallel.Quick.checked_of_tests (Archive.dims4 242 (by decide) (by decide))
    patterns4 plan prices hints valid_prices
    (Pivot.Spaces.Safe.alternate (Pivot.Spaces.Safe.alternate (Pivot.Stream.cached_safe patterns4 evidence scores scores_ok) (Pivot.linear_safe patterns4 sections)) (Pivot.paidMask_safe patterns4 tickets)) all_lifts

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
