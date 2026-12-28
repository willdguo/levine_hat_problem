import Levine.ChartWalshData.Mixed5_2508HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2508

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part54 : Segment testImage 54 60 :=
  @segment _ 54 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2508
