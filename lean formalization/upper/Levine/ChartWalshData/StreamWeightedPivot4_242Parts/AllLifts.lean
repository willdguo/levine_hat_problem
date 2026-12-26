import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part16
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part19
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part21
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part25
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part27
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part31
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part35
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part39
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part43
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part46
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part49

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

theorem all_lifts (p : FourSubspaces.Index) : Pivot.Parallel.Quick.test 4 plan prices hints p = true :=
  ChartWalsh.Intervals.all (combine (combine (combine part0 (combine part16 part19)) (combine part21 (combine part25 part27))) (combine (combine part31 (combine part35 part39)) (combine part43 (combine part46 part49)))) p

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
