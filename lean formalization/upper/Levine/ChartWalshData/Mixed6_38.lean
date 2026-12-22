import Levine.ChartWalshData.Mixed6_38Parts.SpectrumCheck
import Levine.ChartWalshData.Mixed6_38Parts.Prices
import Levine.ChartWalshData.Mixed6_38Parts.Images00
import Levine.ChartWalshData.Mixed6_38Parts.Images03
import Levine.ChartWalshData.Mixed6_38Parts.Images06
import Levine.ChartWalshData.Mixed6_38Parts.Images09
import Levine.ChartWalshData.Mixed6_38Parts.Images12
import Levine.ChartWalshData.Mixed6_38Parts.Images15
import Levine.ChartWalshData.Mixed6_38Parts.Images18
import Levine.ChartWalshData.Mixed6_38Parts.Images21
import Levine.ChartWalshData.Mixed6_38Parts.Images24
import Levine.ChartWalshData.Mixed6_38Parts.Images27
import Levine.ChartWalshData.Mixed6_38Parts.Images30
import Levine.ChartWalshData.Mixed6_38Parts.Images33
import Levine.ChartWalshData.Mixed6_38Parts.Images36
import Levine.ChartWalshData.Mixed6_38Parts.Images39
import Levine.ChartWalshData.Mixed6_38Parts.Images42
import Levine.ChartWalshData.Mixed6_38Parts.Images45
import Levine.ChartWalshData.Mixed6_38Parts.Images48
import Levine.ChartWalshData.Mixed6_38Parts.Images51
import Levine.ChartWalshData.Mixed6_38Parts.Images54
import Levine.ChartWalshData.Mixed6_38Parts.Images57
import Levine.ChartWalshData.Mixed6_38Parts.Images60
import Levine.ChartWalshData.Mixed6_38Parts.Images63
import Levine.ChartWalshData.Mixed6_38Parts.Images66

namespace Levine.ChartWalshPrice.Mixed6_38

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=6) 38)) = true := by
  simp [minors, List.all_append]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  by
    rw [← Pivot.Mixed.Cached.fastTest_eq plan cachedSpectra minors hints p spectra_ok]
    exact ChartWalsh.Intervals.all (combine (combine (combine (combine part0 part3) (combine part6 (combine part9 part12))) (combine (combine part15 (combine part18 part21)) (combine part24 (combine part27 part30)))) (combine (combine (combine part33 (combine part36 part39)) (combine part42 (combine part45 part48))) (combine (combine part51 (combine part54 part57)) (combine part60 (combine part63 part66))))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 38) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns6 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed6_38
