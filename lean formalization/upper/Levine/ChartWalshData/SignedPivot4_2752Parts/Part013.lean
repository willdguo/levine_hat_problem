import Levine.ChartWalshData.SignedPivot4_2752Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_2752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 3, 0], [(5, 7), (5, 4), (5, 0), (4, 7), (4, 0), (2, 1), (2, 0), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2752
