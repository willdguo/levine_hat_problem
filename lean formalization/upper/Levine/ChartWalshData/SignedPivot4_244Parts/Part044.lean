import Levine.ChartWalshData.SignedPivot4_244Parts.Part043

namespace Levine.ChartWalshPrice.SignedPivot4_244

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_244
