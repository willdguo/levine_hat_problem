import Levine.ChartWalshData.Mixed5_2925HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2925

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData012 : minorData012.all (fun v => v.receipt.static (field (r:=5) 2925)) = true := by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2925
