import Levine.ChartWalshData.SignedPivot5_1100Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot5_1100

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(8, 5), (8, 4), (8, 0), (7, 8), (7, 6), (7, 2), (7, 1), (7, 0), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1100
