import Levine.ChartWalshData.SignedPivot5_228Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[2, 1, 3, 1, 2], [(8, 7), (8, 3), (0, 3)]⟩,
  ⟨[0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 0], [(8, 6), (8, 4), (8, 3), (8, 1), (6, 4), (4, 6), (6, 4), (2, 3), (2, 1)]⟩,
  ⟨[0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2], [(8, 7), (8, 6), (8, 4), (8, 1), (6, 4), (4, 6), (6, 4), (2, 3), (2, 1), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_228
