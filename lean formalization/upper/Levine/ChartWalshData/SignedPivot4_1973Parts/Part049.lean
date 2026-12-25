import Levine.ChartWalshData.SignedPivot4_1973Parts.Part048

namespace Levine.ChartWalshPrice.SignedPivot4_1973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2], [(7, 5), (6, 5), (4, 5), (2, 0), (0, 3), (0, 2), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1973
