import Levine.ChartWalshData.SignedPivot4_4673Parts.Part021

namespace Levine.ChartWalshPrice.SignedPivot4_4673

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (7, 5), (7, 3), (6, 7), (6, 5), (6, 4), (6, 3), (6, 2), (7, 6), (5, 7), (5, 6), (5, 4), (5, 3), (5, 2), (6, 5), (2, 3), (1, 3), (1, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_4673
