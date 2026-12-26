import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.TestImage

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel ChartWalsh.Intervals

theorem part49Image65 : Segment testImage 65 66 :=
  @segment _ 65 1 (by kernel_check_true)

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
