import Levine.ChartWalshData.Mixed5_2370HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2370

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData030 : minorData030.all (fun v => v.receipt.static (field (r:=5) 2370)) = true := by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2370
