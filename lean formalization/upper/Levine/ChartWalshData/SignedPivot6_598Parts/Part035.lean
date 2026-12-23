import Levine.ChartWalshData.SignedPivot6_598Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot6_598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 0, 1, 0, 3, 1], [(7, 9), (7, 3), (6, 9), (6, 5), (6, 4), (6, 2), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_598
