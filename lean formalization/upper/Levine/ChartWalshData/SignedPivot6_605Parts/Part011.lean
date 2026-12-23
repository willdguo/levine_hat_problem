import Levine.ChartWalshData.SignedPivot6_605Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 7), (8, 6), (8, 5), (8, 4), (8, 3), (8, 2), (7, 6), (6, 9), (6, 7), (6, 5), (6, 4), (6, 2), (7, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_605
