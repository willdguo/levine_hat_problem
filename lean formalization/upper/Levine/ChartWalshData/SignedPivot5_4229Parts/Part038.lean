import Levine.ChartWalshData.SignedPivot5_4229Parts.Part037

namespace Levine.ChartWalshPrice.SignedPivot5_4229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0], [(8, 7), (8, 4), (7, 8), (7, 4), (8, 7), (6, 7), (6, 4), (6, 0), (5, 7), (5, 6), (5, 3), (5, 2), (5, 0), (4, 8), (8, 4), (2, 3), (2, 1), (1, 2), (1, 0), (0, 3), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4229
