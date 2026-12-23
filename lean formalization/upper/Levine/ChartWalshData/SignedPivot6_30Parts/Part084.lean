import Levine.ChartWalshData.SignedPivot6_30Parts.Part083

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(6, 4), (4, 6), (6, 4), (2, 0), (1, 3), (0, 3), (0, 2), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_30
