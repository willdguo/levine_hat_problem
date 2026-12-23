import Levine.ChartWalshData.SignedPivot6_447Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_447

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3, 0], [(9, 6), (6, 9), (9, 6), (3, 2), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_447
