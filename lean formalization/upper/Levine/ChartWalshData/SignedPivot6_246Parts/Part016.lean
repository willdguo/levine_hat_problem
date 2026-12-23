import Levine.ChartWalshData.SignedPivot6_246Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot6_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 0, 3, 1, 0, 3, 1, 0], [(9, 8), (9, 7), (8, 9), (9, 8), (7, 9), (7, 8), (8, 7), (6, 9), (6, 8), (6, 7), (6, 5), (6, 4), (6, 0), (5, 9), (5, 8), (5, 7), (5, 6), (5, 0), (4, 5), (5, 4), (2, 0), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_246
