import Levine.ChartWalshColumns
import Levine.ChartWalshRotation
namespace Levine.ChartWalshPrice.Adaptive
theorem patterns3 : Patterns 3 := by unfold Patterns; decide +kernel
end Levine.ChartWalshPrice.Adaptive
namespace Levine.LocalDoubleCut.Grid
def rotation3 : List (Move (3+4)) := [(0, 3), (3, 0), (0, 3), (1, 4), (4, 1), (1, 4), (2, 5), (5, 2), (2, 5), (3, 6), (6, 3), (3, 6), (4, 6), (6, 4), (4, 6), (5, 6), (6, 5), (5, 6)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 65536 in
theorem rotation3_ok : Rotates (r:=3) rotation3 := by
  unfold Rotates
  decide +kernel
end Levine.LocalDoubleCut.Grid
