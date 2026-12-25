import Levine.ChartWalshData.SignedPivot6_239Parts.Part034

namespace Levine.ChartWalshPrice.SignedPivot6_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(8, 9), (8, 7), (8, 3), (6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_239
