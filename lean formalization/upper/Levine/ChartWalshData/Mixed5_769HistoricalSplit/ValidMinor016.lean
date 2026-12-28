import Levine.ChartWalshData.Mixed5_769HistoricalSplit.Test

namespace Levine.ChartWalshPrice.Mixed5_769

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData016 : minorData016.all (fun v => v.receipt.static (field (r:=5) 769)) = true := by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_769
