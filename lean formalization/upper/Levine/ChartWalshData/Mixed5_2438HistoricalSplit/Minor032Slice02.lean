import Levine.ChartWalshData.Mixed5_2438Parts.Data

namespace Levine.ChartWalshPrice.Mixed5_2438

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData032_slice02 : ((minorData032.drop 2).take 1).all (fun v => v.receipt.static (field (r:=5) 2438)) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2438
