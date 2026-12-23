import Levine.ChartWalshData.SignedPivot5_259Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot5_259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(7, 8), (7, 3), (6, 5), (5, 6), (6, 5), (4, 8), (4, 6), (4, 5), (4, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_259
