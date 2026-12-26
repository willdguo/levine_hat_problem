import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group0Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group1Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group2Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group3Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group4Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group5Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group6Ok
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Group7Ok

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

theorem entry1Valid : entry1Groups.all (LocalDoubleCut.Polar.Price.valid 242 0xc3c33c3c3c3cc3c3c3c33c3c3c3cc3c3c3c33c3c3c3cc3c3c3c33c3c3c3cc3c3 entry1Price) = true := by
  unfold entry1Groups
  refine Pivot.valid_cons entry1Group0Ok ?_
  refine Pivot.valid_cons entry1Group1Ok ?_
  refine Pivot.valid_cons entry1Group2Ok ?_
  refine Pivot.valid_cons entry1Group3Ok ?_
  refine Pivot.valid_cons entry1Group4Ok ?_
  refine Pivot.valid_cons entry1Group5Ok ?_
  refine Pivot.valid_cons entry1Group6Ok ?_
  refine Pivot.valid_cons entry1Group7Ok ?_
  rfl

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
