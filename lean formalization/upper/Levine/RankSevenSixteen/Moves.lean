import Levine.RankSevenSixteen.Orbits
import Levine.PhysicalBasisXor

/-! Check the label changes, systematic bases, and the individual cut
addresses for all the surviving masks. Thus the orientation argument
only needs to treat the ten displayed binary matrices. -/
namespace Levine.RankSeven.Sixteen
open Anchor CutSpace QuotientBridge SpaceCensus PhysicalCutMasks
open PhysicalBasis

set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

theorem move_checks : (List.finRange 48).all
    (fun j => PhysicalBasis.basic (moves j)) = true := by kernel_check_true

theorem pivots : (List.finRange 10).all
    (fun i => (forms i).form.valid) = true := by kernel_check_true

end Levine.RankSeven.Sixteen
