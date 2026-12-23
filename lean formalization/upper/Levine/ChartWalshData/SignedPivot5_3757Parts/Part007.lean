import Levine.ChartWalshData.SignedPivot5_3757Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_3757

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 0, 3, 0, 1, 0, 2, 1, 3, 1, 2], [(8, 7), (7, 8), (8, 7), (6, 8), (6, 7), (6, 3), (4, 5), (2, 1), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3757
