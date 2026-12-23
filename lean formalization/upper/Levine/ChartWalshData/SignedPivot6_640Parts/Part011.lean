import Levine.ChartWalshData.SignedPivot6_640Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot6_640

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(9, 8), (8, 9), (8, 7), (8, 6), (8, 5), (8, 4), (8, 0), (9, 8), (5, 9), (5, 8), (5, 7), (5, 6), (5, 0), (4, 9), (4, 8), (4, 7), (4, 6), (4, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_640
