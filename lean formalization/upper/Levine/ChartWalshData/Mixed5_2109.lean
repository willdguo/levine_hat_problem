import Levine.ChartWalshData.Mixed5_2109Parts.SpectrumCheck
import Levine.ChartWalshData.Mixed5_2109Parts.Prices
import Levine.ChartWalshData.Mixed5_2109Parts.Minordata000
import Levine.ChartWalshData.Mixed5_2109Parts.Minordata016
import Levine.ChartWalshData.Mixed5_2109Parts.Minordata032
import Levine.ChartWalshData.Mixed5_2109Parts.Minordata048
import Levine.ChartWalshData.Mixed5_2109Parts.Minordata064
import Levine.ChartWalshData.Mixed5_2109Parts.Images00
import Levine.ChartWalshData.Mixed5_2109Parts.Images06
import Levine.ChartWalshData.Mixed5_2109Parts.Images12
import Levine.ChartWalshData.Mixed5_2109Parts.Images18
import Levine.ChartWalshData.Mixed5_2109Parts.Images24
import Levine.ChartWalshData.Mixed5_2109Parts.Images30
import Levine.ChartWalshData.Mixed5_2109Parts.Images36
import Levine.ChartWalshData.Mixed5_2109Parts.Images42
import Levine.ChartWalshData.Mixed5_2109Parts.Images48
import Levine.ChartWalshData.Mixed5_2109Parts.Images54
import Levine.ChartWalshData.Mixed5_2109Parts.Images60
import Levine.ChartWalshData.Mixed5_2109Parts.Images66

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

private theorem valid_minors : minors.all (fun v => v.receipt.static (field (r:=5) 2109)) = true := by
  simp [minors, List.all_append, valid_minorData000, valid_minorData016, valid_minorData032, valid_minorData048, valid_minorData064]

private theorem all_lifts (p : FourSubspaces.Index) : Pivot.Mixed.test plan minors hints p = true :=
  by
    rw [← Pivot.Mixed.Cached.fastTest_eq plan cachedSpectra minors hints p spectra_ok]
    exact ChartWalsh.Intervals.all (combine (combine (combine part0 (combine part6 part12)) (combine part18 (combine part24 part30))) (combine (combine part36 (combine part42 part48)) (combine part54 (combine part60 part66)))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 2109) :=
  Pivot.Mixed.checked_of_tests (by kernel_check_true)
    patterns5 plan minors hints valid_prices (List.all_eq_true.mp valid_minors) all_lifts

end Levine.ChartWalshPrice.Mixed5_2109
