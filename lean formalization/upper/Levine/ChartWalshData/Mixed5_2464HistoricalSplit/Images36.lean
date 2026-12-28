import Levine.ChartWalshData.Mixed5_2464HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2464

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part36 : Segment testImage 36 42 :=
  @segment _ 36 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2464
