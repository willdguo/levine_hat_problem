import Levine.ChartWalshData.SignedPivot6_246Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot6_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 3, 1, 3, 0], [(9, 7), (8, 7), (4, 9), (4, 8), (4, 7), (4, 6), (4, 5), (4, 0), (1, 2), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_246
