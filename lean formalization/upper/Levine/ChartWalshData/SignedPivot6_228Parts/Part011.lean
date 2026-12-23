import Levine.ChartWalshData.SignedPivot6_228Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(9, 8), (8, 9), (9, 8), (7, 9), (7, 8), (7, 3), (6, 5), (5, 6), (6, 5), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_228
