import Levine.ChartWalshData.Mixed5_2995Parts.Prices
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata000
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata012
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata024
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata036
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata048
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata060
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata072
import Levine.ChartWalshData.Mixed5_2995Parts.Minordata084
import Levine.ChartWalshData.Mixed5_2995Parts.Images00
import Levine.ChartWalshData.Mixed5_2995Parts.Images03
import Levine.ChartWalshData.Mixed5_2995Parts.Images06
import Levine.ChartWalshData.Mixed5_2995Parts.Images09
import Levine.ChartWalshData.Mixed5_2995Parts.Images12
import Levine.ChartWalshData.Mixed5_2995Parts.Images15
import Levine.ChartWalshData.Mixed5_2995Parts.Images18
import Levine.ChartWalshData.Mixed5_2995Parts.Images21
import Levine.ChartWalshData.Mixed5_2995Parts.Images24
import Levine.ChartWalshData.Mixed5_2995Parts.Images27
import Levine.ChartWalshData.Mixed5_2995Parts.Images30
import Levine.ChartWalshData.Mixed5_2995Parts.Images33
import Levine.ChartWalshData.Mixed5_2995Parts.Images36
import Levine.ChartWalshData.Mixed5_2995Parts.Images39
import Levine.ChartWalshData.Mixed5_2995Parts.Images42
import Levine.ChartWalshData.Mixed5_2995Parts.Images45
import Levine.ChartWalshData.Mixed5_2995Parts.Images48
import Levine.ChartWalshData.Mixed5_2995Parts.Images51
import Levine.ChartWalshData.Mixed5_2995Parts.Images54
import Levine.ChartWalshData.Mixed5_2995Parts.Images57
import Levine.ChartWalshData.Mixed5_2995Parts.Images60
import Levine.ChartWalshData.Mixed5_2995Parts.Images63
import Levine.ChartWalshData.Mixed5_2995Parts.Images66

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=5) 2995)) = true := by
  simp [minors, List.all_append, valid_minorData000, valid_minorData012, valid_minorData024, valid_minorData036, valid_minorData048, valid_minorData060, valid_minorData072, valid_minorData084]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine (combine part0 part3) (combine part6 (combine part9 part12))) (combine (combine part15 (combine part18 part21)) (combine part24 (combine part27 part30)))) (combine (combine (combine part33 (combine part36 part39)) (combine part42 (combine part45 part48))) (combine (combine part51 (combine part54 part57)) (combine part60 (combine part63 part66))))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 2995) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns5 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed5_2995
