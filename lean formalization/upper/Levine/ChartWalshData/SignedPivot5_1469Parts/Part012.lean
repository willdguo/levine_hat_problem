import Levine.ChartWalshData.SignedPivot5_1469Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot5_1469

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(6, 7), (6, 4), (6, 0), (3, 2), (3, 1), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1469
