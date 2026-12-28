import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Prices
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor000
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor002
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor004
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor006
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor008
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor010
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor012
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor014
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor016
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor018
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor020
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor022
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor024
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor026
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor028
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor030
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor032
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor034
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor036
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor038
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor040
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor042
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor044
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor046
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor048
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor050
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor052
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor054
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.ValidMinor056
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images00
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images06
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images12
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images18
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images24
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images30
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images36
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images42
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images48
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images54
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images60
import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Images66

namespace Levine.ChartWalshPrice.Mixed5_2070

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=5) 2070)) = true := by
  simp only [minors, List.all_append, valid_minorData000, valid_minorData002, valid_minorData004, valid_minorData006, valid_minorData008, valid_minorData010, valid_minorData012, valid_minorData014, valid_minorData016, valid_minorData018, valid_minorData020, valid_minorData022, valid_minorData024, valid_minorData026, valid_minorData028, valid_minorData030, valid_minorData032, valid_minorData034, valid_minorData036, valid_minorData038, valid_minorData040, valid_minorData042, valid_minorData044, valid_minorData046, valid_minorData048, valid_minorData050, valid_minorData052, valid_minorData054, valid_minorData056, Bool.and_true, Bool.true_and]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine part0 (combine part6 part12)) (combine part18 (combine part24 part30))) (combine (combine part36 (combine part42 part48)) (combine part54 (combine part60 part66)))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 2070) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns5 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed5_2070
