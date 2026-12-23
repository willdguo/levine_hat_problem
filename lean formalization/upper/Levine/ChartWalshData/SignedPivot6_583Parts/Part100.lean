import Levine.ChartWalshData.SignedPivot6_583Parts.Part099

namespace Levine.ChartWalshPrice.SignedPivot6_583

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3], [(9, 7), (9, 5), (9, 2), (9, 1), (9, 0), (8, 9), (8, 7), (8, 5), (8, 4), (8, 1), (8, 0), (9, 8), (7, 9), (7, 8), (7, 6), (7, 4), (7, 1), (7, 0), (8, 7), (6, 8), (8, 6), (5, 6), (6, 5), (4, 9), (4, 6), (4, 5), (4, 1), (4, 0), (3, 2), (3, 1), (3, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_583
