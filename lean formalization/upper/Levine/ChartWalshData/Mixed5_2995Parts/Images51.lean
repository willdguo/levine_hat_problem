import Levine.ChartWalshData.Mixed5_2995Parts.Data

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part51 : Segment testImage 51 54 :=
  @segment _ 51 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2995
