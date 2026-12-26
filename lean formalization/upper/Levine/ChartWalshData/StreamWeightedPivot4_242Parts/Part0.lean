import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image00
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image01
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image02
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image03
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image04
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image05
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image06
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image07
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image08
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image09
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image10
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image11
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image12
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image13
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image14
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Part0Image15
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.TestImage

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

theorem part0 : Segment testImage 0 16 :=
  (combine (combine (combine (combine part0Image00 part0Image01) (combine part0Image02 part0Image03)) (combine (combine part0Image04 part0Image05) (combine part0Image06 part0Image07))) (combine (combine (combine part0Image08 part0Image09) (combine part0Image10 part0Image11)) (combine (combine part0Image12 part0Image13) (combine part0Image14 part0Image15))))

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
