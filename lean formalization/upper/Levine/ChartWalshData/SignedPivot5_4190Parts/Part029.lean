import Levine.ChartWalshData.SignedPivot5_4190Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_4190

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(7, 8), (7, 4), (6, 8), (6, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_4190
