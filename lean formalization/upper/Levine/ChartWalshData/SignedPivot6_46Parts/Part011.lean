import Levine.ChartWalshData.SignedPivot6_46Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_46

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 0], [(9, 8), (9, 7), (8, 9), (9, 8), (7, 8), (8, 7), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (2, 1), (2, 0), (1, 2), (2, 1), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_46
