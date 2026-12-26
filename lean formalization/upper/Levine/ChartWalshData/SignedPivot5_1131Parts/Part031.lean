import Levine.ChartWalshData.SignedPivot5_1131Parts.Part030

namespace Levine.ChartWalshPrice.SignedPivot5_1131

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3], [(8, 7), (8, 6), (8, 3), (8, 2), (7, 6), (6, 7), (6, 5), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1131
