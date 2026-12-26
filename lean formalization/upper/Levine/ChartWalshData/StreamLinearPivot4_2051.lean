import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Scores
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Price
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Part00
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Part18
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Part25
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Part31
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Part38
import Levine.ChartWalshData.StreamLinearPivot4_2051Parts.Part45

namespace Levine.ChartWalshPrice.StreamLinearPivot4_2051
open Adaptive SpaceCensus
open GraphCutSpan.Kernel ChartWalsh.Intervals

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Spaces.test 4 plan route hints p = true := by
  rw [← Pivot.PackedSearch.spaceTest_eq]
  exact ChartWalsh.Intervals.all (combine (combine part0 (combine part18 part25)) (combine part31 (combine part38 part45))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 2051) :=
  Pivot.Spaces.checked_of_tests (Archive.dims4 2051 (by decide) (by decide))
    patterns4 plan route hints valid_prices
    (Pivot.Spaces.Safe.alternate (Pivot.Stream.fast_safe patterns4 evidence scores scores_ok) (Pivot.linear_safe patterns4 sections)) all_lifts

end Levine.ChartWalshPrice.StreamLinearPivot4_2051
