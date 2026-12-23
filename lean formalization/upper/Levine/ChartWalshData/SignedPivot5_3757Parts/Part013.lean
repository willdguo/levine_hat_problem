import Levine.ChartWalshData.SignedPivot5_3757Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_3757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 2, 3, 1, 2, 3], [(8, 3), (7, 8), (8, 7), (6, 7), (7, 6), (4, 8), (4, 6), (4, 5), (4, 3), (4, 0), (2, 1), (2, 0), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3757
