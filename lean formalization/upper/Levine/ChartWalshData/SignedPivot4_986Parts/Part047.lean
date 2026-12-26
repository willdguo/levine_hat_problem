import Levine.ChartWalshData.SignedPivot4_986Parts.Part046

namespace Levine.ChartWalshPrice.SignedPivot4_986

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(7, 5), (7, 3), (7, 2), (6, 3), (6, 2), (1, 2), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_986
