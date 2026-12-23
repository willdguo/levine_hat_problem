import Levine.ChartWalshData.SignedPivot4_2752Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot4_2752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(6, 7), (6, 3), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2752
