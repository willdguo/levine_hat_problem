import Levine.ChartWalshData.SignedPivot6_8Parts.Part103

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent4 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0], [(9, 8), (9, 7), (8, 9), (9, 8), (7, 8), (8, 7), (6, 4), (4, 6), (6, 4), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_8
