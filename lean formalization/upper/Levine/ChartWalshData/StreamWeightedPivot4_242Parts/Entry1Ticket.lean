import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Balance
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Shape
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry1Valid

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry1 : Pivot.Ticket 4 242 :=
  ⟨0xc3c33c3c3c3cc3c3c3c33c3c3c3cc3c3c3c33c3c3c3cc3c3c3c33c3c3c3cc3c3, entry1Price, entry1Groups, Pivot.paid_of_groups entry1Price entry1Groups entry1Shape entry1Valid entry1Balance⟩

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
