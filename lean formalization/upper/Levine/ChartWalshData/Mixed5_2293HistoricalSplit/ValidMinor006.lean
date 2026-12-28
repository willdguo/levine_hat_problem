import Levine.ChartWalshData.Mixed5_2293HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2293

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData006 : minorData006.all (fun v => v.receipt.static (field (r:=5) 2293)) = true := by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2293
