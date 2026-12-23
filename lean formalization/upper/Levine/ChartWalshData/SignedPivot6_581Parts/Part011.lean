import Levine.ChartWalshData.SignedPivot6_581Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_581

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 5), (7, 4), (5, 8), (8, 5), (4, 7), (7, 4), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_581
