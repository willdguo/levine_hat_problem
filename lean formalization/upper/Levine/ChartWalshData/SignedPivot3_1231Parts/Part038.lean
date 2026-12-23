import Levine.ChartWalshData.SignedPivot3_1231Parts.Part037

namespace Levine.ChartWalshPrice.SignedPivot3_1231

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[3, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 3], [(6, 4), (4, 6), (6, 4), (3, 2), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (0, 3), (0, 2), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_1231
