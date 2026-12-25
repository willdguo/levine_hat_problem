import Levine.ChartWalshData.SignedPivot4_303Parts.Part066

namespace Levine.ChartWalshPrice.SignedPivot4_303

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(7, 5), (7, 4), (7, 0), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_303
