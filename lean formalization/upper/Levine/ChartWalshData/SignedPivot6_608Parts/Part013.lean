import Levine.ChartWalshData.SignedPivot6_608Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_608

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 3, 1, 0, 2, 3, 1, 0, 2], [(9, 8), (9, 6), (9, 5), (9, 4), (8, 9), (8, 4), (9, 8), (7, 9), (7, 8), (7, 6), (7, 4), (7, 1), (6, 9), (6, 4), (9, 6), (5, 8), (8, 5), (4, 9), (4, 8), (8, 4), (3, 2), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot6_608
