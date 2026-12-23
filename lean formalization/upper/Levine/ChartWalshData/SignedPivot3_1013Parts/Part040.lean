import Levine.ChartWalshData.SignedPivot3_1013Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot3_1013

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(6, 4), (5, 4), (5, 0), (2, 0), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 0, 1, 3], [(6, 4), (5, 4), (5, 0), (3, 2), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_1013
