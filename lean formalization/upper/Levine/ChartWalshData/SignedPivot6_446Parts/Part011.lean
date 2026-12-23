import Levine.ChartWalshData.SignedPivot6_446Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_446

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(9, 7), (8, 7), (8, 5), (7, 8), (7, 5), (8, 7), (6, 8), (6, 5), (5, 8), (5, 7), (7, 5), (3, 1), (3, 0), (2, 1), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_446
