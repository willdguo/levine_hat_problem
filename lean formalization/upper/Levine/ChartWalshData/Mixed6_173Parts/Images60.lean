import Levine.ChartWalshData.Mixed6_173Parts.Data

namespace Levine.ChartWalshPrice.Mixed6_173

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part60 : Segment testImage 60 63 :=
  @segment _ 60 3 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed6_173
