import Levine.ChartWalshData.SignedPivot6_620Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(9, 7), (9, 6), (9, 5), (9, 4), (9, 3), (9, 2), (7, 6), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_620
