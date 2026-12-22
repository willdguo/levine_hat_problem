import Levine.ChartWalshData.ForcedK4_205Parts.Image00
import Levine.ChartWalshData.ForcedK4_205Parts.Image01
import Levine.ChartWalshData.ForcedK4_205Parts.Image02
import Levine.ChartWalshData.ForcedK4_205Parts.Image03
import Levine.ChartWalshData.ForcedK4_205Parts.Image04
import Levine.ChartWalshData.ForcedK4_205Parts.Image05
import Levine.ChartWalshData.ForcedK4_205Parts.Image06
import Levine.ChartWalshData.ForcedK4_205Parts.Image07
import Levine.ChartWalshData.ForcedK4_205Parts.Image08
import Levine.ChartWalshData.ForcedK4_205Parts.Image09
import Levine.ChartWalshData.ForcedK4_205Parts.Image10
import Levine.ChartWalshData.ForcedK4_205Parts.Image11
import Levine.ChartWalshData.ForcedK4_205Parts.Image12
import Levine.ChartWalshData.ForcedK4_205Parts.Image13
import Levine.ChartWalshData.ForcedK4_205Parts.Image14
import Levine.ChartWalshData.ForcedK4_205Parts.Image15
import Levine.ChartWalshData.ForcedK4_205Parts.Image16
import Levine.ChartWalshData.ForcedK4_205Parts.Image17
import Levine.ChartWalshData.ForcedK4_205Parts.Image18
import Levine.ChartWalshData.ForcedK4_205Parts.Image19
import Levine.ChartWalshData.ForcedK4_205Parts.Image20
import Levine.ChartWalshData.ForcedK4_205Parts.Image21
import Levine.ChartWalshData.ForcedK4_205Parts.Image22

namespace Levine.ChartWalshPrice.ForcedK4_205
open Adaptive SpaceCensus GraphCutSpan.Kernel ChartWalsh.Intervals
open Levine.ChartForcedK4
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem all_lifts (p : FourSubspaces.Index) : Pivot.Spaces.test 4 plan guard hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine (combine part0 part3) (combine part6 (combine part9 part12))) (combine (combine part15 (combine part18 part21)) (combine part24 (combine part27 part30)))) (combine (combine (combine part33 (combine part36 part39)) (combine part42 (combine part45 part48))) (combine (combine part51 (combine part54 part57)) (combine part60 (combine part63 part66))))) p

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 205) :=
  Pivot.Spaces.checked_of_tests (Archive.dims4 205 (by decide) (by decide))
    patterns4 plan guard hints prices guard_ok all_lifts

end Levine.ChartWalshPrice.ForcedK4_205
