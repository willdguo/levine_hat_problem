import Levine.ChartWalshData.SignedPivot6_502Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot6_502

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3, 0], [(9, 8), (9, 6), (9, 4), (9, 0), (8, 9), (8, 7), (8, 6), (8, 4), (8, 0), (7, 6), (6, 7), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_502
