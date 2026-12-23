import Levine.ChartWalshData.SignedPivot5_259Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 3, 1, 3, 0], [(7, 8), (7, 6), (7, 4), (7, 1), (5, 8), (5, 6), (5, 0), (4, 5), (5, 4), (2, 0), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_259
