import Levine.ChartWalshData.SignedPivot6_598Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot6_598

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 9), (8, 3), (7, 9), (7, 3), (6, 4), (5, 9), (5, 6), (5, 2), (4, 6), (6, 4), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_598
