import Levine.ChartWalshData.SignedPivot6_239Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot6_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(8, 9), (8, 3), (6, 9), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_239
