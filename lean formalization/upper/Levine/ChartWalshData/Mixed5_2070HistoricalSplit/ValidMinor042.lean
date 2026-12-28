import Levine.ChartWalshData.Mixed5_2070HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_2070

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData042 : minorData042.all (fun v => v.receipt.static (field (r:=5) 2070)) = true := by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2070
