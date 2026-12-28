import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Prices
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.ValidMinor000
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.ValidMinor002
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.ValidMinor004
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.ValidMinor006
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.ValidMinor008
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.ValidMinor010
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images00
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images06
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images12
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images18
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images24
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images30
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images36
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images42
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images48
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images54
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images60
import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Images66

namespace Levine.ChartWalshPrice.Mixed5_1255

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=5) 1255)) = true := by
  simp only [minors, List.all_append, valid_minorData000, valid_minorData002, valid_minorData004, valid_minorData006, valid_minorData008, valid_minorData010, Bool.and_true, Bool.true_and]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine part0 (combine part6 part12)) (combine part18 (combine part24 part30))) (combine (combine part36 (combine part42 part48)) (combine part54 (combine part60 part66)))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 1255) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns5 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed5_1255
