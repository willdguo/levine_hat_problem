import Levine.ChartWalshData.SignedPivot5_1164Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot5_1164

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0], [(6, 5), (1, 0), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1164
