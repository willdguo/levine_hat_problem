import Levine.ChartWalshData.SignedPivot6_620Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1], [(9, 8), (7, 6), (6, 8), (6, 7), (7, 6), (5, 4), (4, 8), (4, 5), (5, 4), (3, 2), (2, 3), (2, 0), (3, 2), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_620
