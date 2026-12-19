import Levine.ChartWalshPlane

namespace Levine.LocalDoubleCut.Grid

/-- Rotate the six tail bits past the four syndrome bits. -/
def rotation6 : List (Move (6+4)) :=
  [(0,6), (6,0), (0,6),
   (1,7), (7,1), (1,7),
   (2,8), (8,2), (2,8),
   (3,9), (9,3), (3,9),
   (4,6), (6,4), (4,6),
   (5,7), (7,5), (5,7),
   (6,8), (8,6), (6,8),
   (7,9), (9,7), (7,9)]

set_option maxHeartbeats 0 in
set_option maxRecDepth 65536 in
theorem rotation6_ok : Rotates (r:=6) rotation6 := by
  unfold Rotates
  decide +kernel

end Levine.LocalDoubleCut.Grid
