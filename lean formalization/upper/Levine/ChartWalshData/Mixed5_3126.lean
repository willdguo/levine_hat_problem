import Levine.ChartWalshData.Mixed5_3126Parts.Prices
import Levine.ChartWalshData.Mixed5_3126Parts.Minordata000
import Levine.ChartWalshData.Mixed5_3126Parts.Minordata016
import Levine.ChartWalshData.Mixed5_3126Parts.Minordata032
import Levine.ChartWalshData.Mixed5_3126Parts.Minordata048
import Levine.ChartWalshData.Mixed5_3126Parts.Minordata064
import Levine.ChartWalshData.Mixed5_3126Parts.Minordata080
import Levine.ChartWalshData.Mixed5_3126Parts.Images00
import Levine.ChartWalshData.Mixed5_3126Parts.Images06
import Levine.ChartWalshData.Mixed5_3126Parts.Images12
import Levine.ChartWalshData.Mixed5_3126Parts.Images18
import Levine.ChartWalshData.Mixed5_3126Parts.Images24
import Levine.ChartWalshData.Mixed5_3126Parts.Images30
import Levine.ChartWalshData.Mixed5_3126Parts.Images36
import Levine.ChartWalshData.Mixed5_3126Parts.Images42
import Levine.ChartWalshData.Mixed5_3126Parts.Images48
import Levine.ChartWalshData.Mixed5_3126Parts.Images54
import Levine.ChartWalshData.Mixed5_3126Parts.Images60
import Levine.ChartWalshData.Mixed5_3126Parts.Images66

namespace Levine.ChartWalshPrice.Mixed5_3126

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=5) 3126)) = true := by
  simp [minors, List.all_append, valid_minorData000, valid_minorData016, valid_minorData032, valid_minorData048, valid_minorData064, valid_minorData080]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine part0 (combine part6 part12)) (combine part18 (combine part24 part30))) (combine (combine part36 (combine part42 part48)) (combine part54 (combine part60 part66)))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 3126) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns5 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed5_3126
