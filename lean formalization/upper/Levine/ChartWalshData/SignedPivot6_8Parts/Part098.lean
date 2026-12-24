import Levine.ChartWalshData.SignedPivot6_8Parts.Part097

namespace Levine.ChartWalshPrice.SignedPivot6_8

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 3, 1, 3, 0, 1, 2, 3, 1, 0, 3], [(9, 8), (9, 7), (9, 6), (9, 5), (9, 4), (8, 9), (8, 7), (8, 6), (8, 4), (9, 8), (7, 9), (7, 6), (9, 7), (6, 9), (9, 6), (5, 8), (8, 5), (4, 7), (7, 4), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_8
