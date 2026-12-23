import Levine.ChartWalshData.SignedPivot6_605Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_605

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(9, 7), (9, 6), (9, 2), (9, 1), (9, 0), (8, 6), (7, 9), (7, 6), (7, 5), (7, 4), (7, 1), (7, 0), (9, 7), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_605
