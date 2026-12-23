import Levine.ChartWalshData.SignedPivot5_1100Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot5_1100

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 0, 1, 0, 3, 0], [(8, 6), (6, 8), (6, 5), (6, 4), (6, 0), (8, 6), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1100
