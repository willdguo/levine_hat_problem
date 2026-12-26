import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Data

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem valid_prices : fastValid 4 242 plan = true := by kernel_check_true

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
