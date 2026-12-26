import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Balance
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Shape
import Levine.ChartWalshData.StreamWeightedPivot4_242Parts.Entry0Valid

namespace Levine.ChartWalshPrice.StreamWeightedPivot4_242
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

def entry0 : Pivot.Ticket 4 242 :=
  ⟨0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff, entry0Price, entry0Groups, Pivot.paid_of_groups entry0Price entry0Groups entry0Shape entry0Valid entry0Balance⟩

end Levine.ChartWalshPrice.StreamWeightedPivot4_242
