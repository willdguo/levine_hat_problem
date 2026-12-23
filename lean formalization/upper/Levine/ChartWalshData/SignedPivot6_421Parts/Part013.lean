import Levine.ChartWalshData.SignedPivot6_421Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_421

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(9, 7), (8, 9), (8, 7), (8, 6), (8, 5), (8, 4), (8, 0), (9, 8), (7, 9), (7, 5), (7, 4), (7, 0), (6, 9), (6, 8), (6, 7), (6, 5), (6, 4), (6, 0), (7, 6), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_421
