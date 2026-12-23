import Levine.ChartWalshData.SignedPivot6_447Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_447

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 3, 1, 3, 0, 1, 2, 3, 0, 1, 0, 3, 1, 3], [(9, 6), (8, 5), (7, 5), (6, 9), (6, 5), (9, 6), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_447
