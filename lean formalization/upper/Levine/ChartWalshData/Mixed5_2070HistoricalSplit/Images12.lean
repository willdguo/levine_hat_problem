import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2070

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part12 : Segment testImage 12 18 :=
  @segment _ 12 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2070
