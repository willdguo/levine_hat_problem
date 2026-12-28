import Levine.ChartWalshData.Mixed5_1204HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_1204

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

open GraphCutSpan.Kernel

theorem part6 : Segment testImage 6 12 :=
  @segment _ 6 6 (by kernel_check_true)

end Levine.ChartWalshPrice.Mixed5_1204
