import Levine.ChartWalshData.SignedPivot5_4233Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot5_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(8, 7), (7, 8), (7, 6), (8, 7), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4233
