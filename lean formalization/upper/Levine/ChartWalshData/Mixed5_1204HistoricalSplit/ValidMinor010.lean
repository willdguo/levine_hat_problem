import Levine.ChartWalshData.Mixed5_1204HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_1204

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData010 : minorData010.all (fun v => v.receipt.static (field (r:=5) 1204)) = true := by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_1204
