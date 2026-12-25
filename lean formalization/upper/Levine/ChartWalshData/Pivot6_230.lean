import Levine.ChartWalshData.Pivot6_230Parts.Valid
import Levine.ChartWalshData.Pivot6_230Parts.Complete

namespace Levine.ChartWalshPrice.Pivot6_230
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open Parts

theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 230) :=
  Pivot.Parallel.Bundle.checked_of_tests (Archive.dims6 230 (by decide) (by decide))
    patterns6 plan .none hints valid True.intro (rot:=rotation6) rotation6_ok bank covered


end Levine.ChartWalshPrice.Pivot6_230
