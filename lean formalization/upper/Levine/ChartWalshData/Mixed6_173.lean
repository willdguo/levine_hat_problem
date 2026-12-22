import Levine.ChartWalshData.Mixed6_173Parts.SpectrumCheck
import Levine.ChartWalshData.Mixed6_173Parts.Prices
import Levine.ChartWalshData.Mixed6_173Parts.Minordata000
import Levine.ChartWalshData.Mixed6_173Parts.Minordata012
import Levine.ChartWalshData.Mixed6_173Parts.Minordata024
import Levine.ChartWalshData.Mixed6_173Parts.Minordata036
import Levine.ChartWalshData.Mixed6_173Parts.Minordata048
import Levine.ChartWalshData.Mixed6_173Parts.Minordata060
import Levine.ChartWalshData.Mixed6_173Parts.Minordata072
import Levine.ChartWalshData.Mixed6_173Parts.Minordata084
import Levine.ChartWalshData.Mixed6_173Parts.Minordata096
import Levine.ChartWalshData.Mixed6_173Parts.Minordata108
import Levine.ChartWalshData.Mixed6_173Parts.Images00
import Levine.ChartWalshData.Mixed6_173Parts.Images03
import Levine.ChartWalshData.Mixed6_173Parts.Images06
import Levine.ChartWalshData.Mixed6_173Parts.Images09
import Levine.ChartWalshData.Mixed6_173Parts.Images12
import Levine.ChartWalshData.Mixed6_173Parts.Images15
import Levine.ChartWalshData.Mixed6_173Parts.Images18
import Levine.ChartWalshData.Mixed6_173Parts.Images21
import Levine.ChartWalshData.Mixed6_173Parts.Images24
import Levine.ChartWalshData.Mixed6_173Parts.Images27
import Levine.ChartWalshData.Mixed6_173Parts.Images30
import Levine.ChartWalshData.Mixed6_173Parts.Images33
import Levine.ChartWalshData.Mixed6_173Parts.Images36
import Levine.ChartWalshData.Mixed6_173Parts.Images39
import Levine.ChartWalshData.Mixed6_173Parts.Images42
import Levine.ChartWalshData.Mixed6_173Parts.Images45
import Levine.ChartWalshData.Mixed6_173Parts.Images48
import Levine.ChartWalshData.Mixed6_173Parts.Images51
import Levine.ChartWalshData.Mixed6_173Parts.Images54
import Levine.ChartWalshData.Mixed6_173Parts.Images57
import Levine.ChartWalshData.Mixed6_173Parts.Images60
import Levine.ChartWalshData.Mixed6_173Parts.Images63
import Levine.ChartWalshData.Mixed6_173Parts.Images66

namespace Levine.ChartWalshPrice.Mixed6_173

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=6) 173)) = true := by
  simp [minors, List.all_append, valid_minorData000, valid_minorData012, valid_minorData024, valid_minorData036, valid_minorData048, valid_minorData060, valid_minorData072, valid_minorData084, valid_minorData096, valid_minorData108]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  by
    rw [← Pivot.Mixed.Cached.fastTest_eq plan cachedSpectra minors hints p spectra_ok]
    exact ChartWalsh.Intervals.all (combine (combine (combine (combine part0 part3) (combine part6 (combine part9 part12))) (combine (combine part15 (combine part18 part21)) (combine part24 (combine part27 part30)))) (combine (combine (combine part33 (combine part36 part39)) (combine part42 (combine part45 part48))) (combine (combine part51 (combine part54 part57)) (combine part60 (combine part63 part66))))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 173) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns6 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed6_173
