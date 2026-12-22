import Levine.ChartWalshData.Mixed5_2995Parts.Data

namespace Levine.ChartWalshPrice.Mixed5_2995

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part21 : Segment testImage 21 24 :=
  @segment _ 21 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2995
