import Levine.ChartWalshData.SignedPivot6_503Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_503

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 0], [(9, 7), (9, 6), (9, 4), (9, 0), (8, 9), (8, 6), (7, 9), (7, 8), (7, 4), (7, 0), (6, 9), (6, 7), (6, 4), (6, 0), (2, 3), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_503
