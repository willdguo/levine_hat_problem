import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Data

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem entry1Shape : ChartWalshPrice.shape 4 (fastColumn 4 242) entry1Price = true := by kernel_check_true

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
