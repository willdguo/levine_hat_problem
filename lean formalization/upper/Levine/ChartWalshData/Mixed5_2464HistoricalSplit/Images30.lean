import Levine.ChartWalshData.Mixed5_2464HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2464

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part30 : Segment testImage 30 36 :=
  @segment _ 30 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2464
