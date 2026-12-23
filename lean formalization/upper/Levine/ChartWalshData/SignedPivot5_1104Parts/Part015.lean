import Levine.ChartWalshData.SignedPivot5_1104Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_1104

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(8, 7), (8, 6), (8, 5), (8, 4), (8, 2), (8, 1), (7, 6), (6, 7), (6, 5), (6, 4), (6, 0), (7, 6), (3, 2), (3, 1), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1104
