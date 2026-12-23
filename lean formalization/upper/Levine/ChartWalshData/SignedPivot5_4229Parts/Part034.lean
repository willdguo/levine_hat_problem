import Levine.ChartWalshData.SignedPivot5_4229Parts.Part033

namespace Levine.ChartWalshPrice.SignedPivot5_4229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 2, 1, 3, 1, 0, 2, 3, 0], [(8, 7), (7, 8), (8, 7), (6, 8), (6, 7), (6, 3), (5, 8), (5, 6), (5, 4), (5, 3), (5, 0), (4, 8), (4, 6), (4, 3), (4, 0), (2, 3), (2, 1), (2, 0), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4229
