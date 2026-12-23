import Levine.ChartWalshData.SignedPivot6_635Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_635

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 6), (7, 8), (7, 5), (7, 4), (7, 3), (7, 2), (6, 9), (6, 8), (6, 5), (6, 4), (6, 2), (8, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_635
