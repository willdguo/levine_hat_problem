import Levine.ChartWalshData.SignedPivot5_1533Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_1533

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 3, 0, 1, 2, 3, 1, 3], [(8, 7), (8, 6), (8, 1), (8, 0), (7, 8), (7, 6), (7, 5), (7, 2), (7, 1), (7, 0), (8, 7), (6, 8), (6, 7), (6, 3), (6, 1), (6, 0), (5, 8), (5, 7), (5, 6), (5, 3), (5, 1), (5, 0), (6, 5), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1533
