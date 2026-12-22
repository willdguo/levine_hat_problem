import Levine.ChartWalshData.Mixed6_173Parts.Data

namespace Levine.ChartWalshPrice.Mixed6_173

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part15 : Segment testImage 15 18 :=
  @segment _ 15 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed6_173
