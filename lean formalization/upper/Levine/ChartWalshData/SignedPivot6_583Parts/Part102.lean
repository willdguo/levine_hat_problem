import Levine.ChartWalshData.SignedPivot6_583Parts.Part101

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3], [(9, 8), (9, 7), (9, 5), (9, 4), (9, 1), (9, 0), (8, 9), (8, 7), (8, 6), (8, 4), (8, 2), (8, 1), (8, 0), (7, 9), (7, 8), (7, 5), (7, 4), (7, 2), (7, 1), (7, 0), (6, 7), (6, 5), (7, 6), (5, 7), (7, 5), (4, 8), (8, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 3), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_583
