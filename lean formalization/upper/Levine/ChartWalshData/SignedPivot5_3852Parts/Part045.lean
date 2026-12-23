import Levine.ChartWalshData.SignedPivot5_3852Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot5_3852

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 7), (8, 6), (8, 4), (8, 3), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3852
