import Levine.ChartWalshData.SignedPivot4_4673Parts.Part025

namespace Levine.ChartWalshPrice.SignedPivot4_4673

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 0, 2, 3, 1, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (7, 6), (5, 7), (5, 4), (5, 3), (5, 2), (4, 6), (4, 5), (4, 2), (4, 1), (3, 2), (3, 1), (3, 0), (2, 3), (2, 0), (1, 3), (3, 1), (0, 2), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4673
