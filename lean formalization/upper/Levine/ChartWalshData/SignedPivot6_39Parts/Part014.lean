import Levine.ChartWalshData.SignedPivot6_39Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot6_39

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3], [(9, 8), (8, 9), (9, 8), (6, 5), (5, 6), (6, 5), (2, 3), (1, 0), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_39
