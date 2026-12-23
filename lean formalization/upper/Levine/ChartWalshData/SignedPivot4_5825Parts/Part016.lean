import Levine.ChartWalshData.SignedPivot4_5825Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_5825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 1], [(7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 2), (6, 0), (7, 6), (5, 7), (5, 6), (5, 4), (5, 2), (5, 0), (6, 5), (3, 2), (3, 1), (3, 0), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5825
