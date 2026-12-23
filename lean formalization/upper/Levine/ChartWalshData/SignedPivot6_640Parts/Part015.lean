import Levine.ChartWalshData.SignedPivot6_640Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot6_640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(9, 8), (8, 9), (8, 4), (9, 8), (7, 6), (6, 7), (7, 6), (5, 9), (5, 8), (5, 7), (5, 6), (5, 0), (2, 3), (2, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_640
