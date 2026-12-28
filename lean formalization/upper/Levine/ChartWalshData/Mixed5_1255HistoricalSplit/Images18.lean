import Levine.ChartWalshData.Mixed5_1255HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_1255

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part18 : Segment testImage 18 24 :=
  @segment _ 18 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_1255
