import Levine.ChartWalshData.Mixed5_2438Parts.Data

namespace Levine.ChartWalshPrice.Mixed5_2438

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData016_slice14 : ((minorData016.drop 14).take 2).all (fun v => v.receipt.static (field (r:=5) 2438)) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2438
