import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Prices
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor000
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor002
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor004
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor006
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor008
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor010
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor012
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor014
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor016
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor018
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor020
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor022
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor024
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor026
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor028
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor030
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor032
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor034
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor036
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor038
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor040
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor042
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor044
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor046
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor048
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor050
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor052
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor054
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor056
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor058
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor060
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor062
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor064
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor066
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor068
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor070
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor072
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor074
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor076
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor078
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.ValidMinor080
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images00
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images06
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images12
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images18
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images24
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images30
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images36
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images42
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images48
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images54
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images60
import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Images66

namespace Levine.ChartWalshPrice.Mixed5_769

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=5) 769)) = true := by
  simp only [minors, List.all_append, valid_minorData000, valid_minorData002, valid_minorData004, valid_minorData006, valid_minorData008, valid_minorData010, valid_minorData012, valid_minorData014, valid_minorData016, valid_minorData018, valid_minorData020, valid_minorData022, valid_minorData024, valid_minorData026, valid_minorData028, valid_minorData030, valid_minorData032, valid_minorData034, valid_minorData036, valid_minorData038, valid_minorData040, valid_minorData042, valid_minorData044, valid_minorData046, valid_minorData048, valid_minorData050, valid_minorData052, valid_minorData054, valid_minorData056, valid_minorData058, valid_minorData060, valid_minorData062, valid_minorData064, valid_minorData066, valid_minorData068, valid_minorData070, valid_minorData072, valid_minorData074, valid_minorData076, valid_minorData078, valid_minorData080, Bool.and_true, Bool.true_and]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine part0 (combine part6 part12)) (combine part18 (combine part24 part30))) (combine (combine part36 (combine part42 part48)) (combine part54 (combine part60 part66)))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 769) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns5 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed5_769
