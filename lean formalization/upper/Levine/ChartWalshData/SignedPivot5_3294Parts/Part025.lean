import Levine.ChartWalshData.SignedPivot5_3294Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_3294

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1], [(8, 7), (8, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3294
