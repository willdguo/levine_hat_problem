import Levine.ChartWalshData.SignedPivot4_4673Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_4673

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3, 0, 1], [(7, 4), (7, 3), (7, 1), (7, 0), (6, 7), (6, 3), (6, 2), (6, 1), (6, 0), (5, 7), (5, 6), (5, 4), (5, 3), (5, 2), (5, 1), (4, 7), (4, 3), (4, 0), (7, 4), (3, 1), (3, 0), (2, 3), (3, 2), (1, 3), (1, 2), (0, 2), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4673
