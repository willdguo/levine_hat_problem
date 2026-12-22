import Levine.CoreGeometryValues.Data

namespace Levine.CoreGeometry

open CutSpace FiniteGame Anchor Terminal OldProfile

set_option maxHeartbeats 1000000 in
set_option maxRecDepth 16384 in
theorem values_row9 : ∀ s : Slot,
    AnchorDegrees.number (coreScreen 9) s = values 9 s := by decide +kernel

end Levine.CoreGeometry
