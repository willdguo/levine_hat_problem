import Levine.ChartWalshData.SignedPivot5_4229Parts.Part035

namespace Levine.ChartWalshPrice.SignedPivot5_4229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0], [(8, 7), (8, 6), (8, 3), (7, 8), (7, 4), (7, 3), (7, 0), (6, 8), (6, 3), (5, 6), (5, 1), (4, 8), (4, 7), (4, 6), (4, 3), (4, 0), (6, 4), (3, 0), (1, 3), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4229
