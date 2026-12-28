import Levine.ChartWalshData.Mixed5_2370HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2370

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part60 : Segment testImage 60 66 :=
  @segment _ 60 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_2370
