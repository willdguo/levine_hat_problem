import Levine.ChartWalshData.SignedPivot6_246Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot6_246

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 0, 3, 0, 1], [(9, 8), (9, 7), (8, 9), (8, 7), (9, 8), (7, 9), (7, 8), (8, 7), (6, 4), (5, 9), (5, 8), (5, 7), (5, 6), (5, 0), (4, 6), (6, 4), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_246
