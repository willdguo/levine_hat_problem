import Levine.ChartWalshData.Mixed5_2109Parts.Data

namespace Levine.ChartWalshPrice.Mixed5_2109

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData032_slice12 : ((minorData032.drop 12).take 2).all (fun v => v.receipt.static (field (r:=5) 2109)) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_2109
