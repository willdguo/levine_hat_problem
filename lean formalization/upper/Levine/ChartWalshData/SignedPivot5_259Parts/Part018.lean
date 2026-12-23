import Levine.ChartWalshData.SignedPivot5_259Parts.Part017

namespace Levine.ChartWalshPrice.SignedPivot5_259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 0, 1, 0], [(7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (6, 4), (5, 6), (6, 5), (4, 5), (5, 4), (2, 3), (2, 1), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_259
