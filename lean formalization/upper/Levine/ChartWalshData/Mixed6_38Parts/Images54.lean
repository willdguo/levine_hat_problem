import Levine.ChartWalshData.Mixed6_38Parts.Data

namespace Levine.ChartWalshPrice.Mixed6_38

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part54 : Segment testImage 54 57 :=
  @segment _ 54 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed6_38
