import Levine.ChartWalshData.SignedPivot4_5825Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot4_5825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent4 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 0), (6, 7), (6, 2), (6, 1), (6, 0), (5, 4), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (2, 0), (1, 2), (2, 1), (0, 2), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5825
