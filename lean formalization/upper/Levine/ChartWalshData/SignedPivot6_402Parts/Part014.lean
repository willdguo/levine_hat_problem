import Levine.ChartWalshData.SignedPivot6_402Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot6_402

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(9, 7), (8, 9), (8, 6), (8, 5), (8, 4), (8, 2), (8, 1), (7, 9), (7, 6), (9, 7), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_402
