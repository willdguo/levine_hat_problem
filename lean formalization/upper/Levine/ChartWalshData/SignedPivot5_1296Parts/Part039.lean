import Levine.ChartWalshData.SignedPivot5_1296Parts.Part038

namespace Levine.ChartWalshPrice.SignedPivot5_1296

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0], [(8, 5), (7, 5), (6, 5), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 1], [(8, 7), (7, 8), (8, 7), (2, 3)]⟩,
  ⟨[0, 1, 0, 2, 1, 3, 1, 0, 2, 1], [(8, 7), (7, 8), (7, 5), (8, 7), (6, 5), (2, 3), (1, 0), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1296
