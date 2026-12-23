import Levine.ChartWalshData.SignedPivot5_3773Parts.Part024

namespace Levine.ChartWalshPrice.SignedPivot5_3773

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 6), (8, 5), (8, 4), (8, 3), (8, 2), (7, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3773
