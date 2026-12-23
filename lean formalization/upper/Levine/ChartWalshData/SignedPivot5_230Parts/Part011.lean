import Levine.ChartWalshData.SignedPivot5_230Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_230

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 0], [(8, 6), (8, 4), (8, 3), (8, 1), (6, 4), (4, 6), (6, 4), (2, 3), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_230
