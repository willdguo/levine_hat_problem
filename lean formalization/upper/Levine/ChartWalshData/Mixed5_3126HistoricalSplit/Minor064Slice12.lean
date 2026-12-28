import Levine.ChartWalshData.Mixed5_3126Parts.Data

namespace Levine.ChartWalshPrice.Mixed5_3126

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData064_slice12 : ((minorData064.drop 12).take 2).all (fun v => v.receipt.static (field (r:=5) 3126)) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.Mixed5_3126
