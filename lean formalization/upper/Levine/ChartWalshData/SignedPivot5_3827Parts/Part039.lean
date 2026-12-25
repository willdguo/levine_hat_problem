import Levine.ChartWalshData.SignedPivot5_3827Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot5_3827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 3, 0, 1], [(8, 7), (8, 6), (7, 8), (7, 6), (7, 5), (8, 7), (6, 8), (6, 7), (6, 5), (7, 6), (4, 8), (4, 7), (4, 6), (4, 0), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3827
