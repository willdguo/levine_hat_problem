import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Data

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem entry1Group6Ok : LocalDoubleCut.Polar.Price.valid 242 0xc3c33c3c3c3cc3c3c3c33c3c3c3cc3c3c3c33c3c3c3cc3c3c3c33c3c3c3cc3c3 entry1Price entry1Group6 = true := by kernel_check_true

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
