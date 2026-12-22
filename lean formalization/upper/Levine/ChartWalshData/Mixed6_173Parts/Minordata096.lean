import Levine.ChartWalshData.Mixed6_173Parts.Data

namespace Levine.ChartWalshPrice.Mixed6_173

open Adaptive SpaceCensus PhysicalCutMasks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_minorData096 : minorData096.all (fun v => v.receipt.static (field (r:=6) 173)) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.Mixed6_173
