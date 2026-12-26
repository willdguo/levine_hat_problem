import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Data

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem entry0Group2Ok : LocalDoubleCut.Polar.Price.valid 242 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff entry0Price entry0Group2 = true := by kernel_check_true

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
