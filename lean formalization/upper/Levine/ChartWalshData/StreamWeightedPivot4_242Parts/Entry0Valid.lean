import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Group0Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Group1Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Group2Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Group3Ok

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem entry0Valid : entry0Groups.all (LocalDoubleCut.Polar.Price.valid 242 0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff entry0Price) = true := by
  unfold entry0Groups
  refine Pivot.valid_cons entry0Group0Ok ?_
  refine Pivot.valid_cons entry0Group1Ok ?_
  refine Pivot.valid_cons entry0Group2Ok ?_
  refine Pivot.valid_cons entry0Group3Ok ?_
  rfl

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
