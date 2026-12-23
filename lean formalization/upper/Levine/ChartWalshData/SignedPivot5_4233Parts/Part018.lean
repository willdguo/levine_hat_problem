import Levine.ChartWalshData.SignedPivot5_4233Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot5_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2], [(8, 6), (8, 4), (7, 8), (7, 6), (8, 7), (6, 8), (6, 4), (5, 4), (2, 3), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4233
