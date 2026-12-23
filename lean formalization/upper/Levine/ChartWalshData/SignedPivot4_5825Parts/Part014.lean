import Levine.ChartWalshData.SignedPivot4_5825Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot4_5825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 0, 1, 0], [(6, 5), (5, 6), (5, 4), (6, 5), (4, 7), (4, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5825
