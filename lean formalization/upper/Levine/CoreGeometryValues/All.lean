import Levine.CoreGeometryValues.Row0
import Levine.CoreGeometryValues.Row1
import Levine.CoreGeometryValues.Row2
import Levine.CoreGeometryValues.Row3
import Levine.CoreGeometryValues.Row4
import Levine.CoreGeometryValues.Row5
import Levine.CoreGeometryValues.Row6
import Levine.CoreGeometryValues.Row7
import Levine.CoreGeometryValues.Row8
import Levine.CoreGeometryValues.Row9

namespace Levine.CoreGeometry

open CutSpace FiniteGame Anchor Terminal OldProfile

set_option maxHeartbeats 2000000 in
set_option maxRecDepth 65536 in
theorem values_correct : ∀ (k : Fin 10) (s : Slot),
    AnchorDegrees.number (coreScreen k) s = values k s := by
  intro k
  fin_cases k
  · exact values_row0
  · exact values_row1
  · exact values_row2
  · exact values_row3
  · exact values_row4
  · exact values_row5
  · exact values_row6
  · exact values_row7
  · exact values_row8
  · exact values_row9

end Levine.CoreGeometry
