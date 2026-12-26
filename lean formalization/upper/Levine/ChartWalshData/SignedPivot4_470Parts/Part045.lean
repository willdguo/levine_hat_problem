import Levine.ChartWalshData.SignedPivot4_470Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_470

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(6, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_470
