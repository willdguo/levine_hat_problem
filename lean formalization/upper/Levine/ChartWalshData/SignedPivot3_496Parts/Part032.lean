import Levine.ChartWalshData.SignedPivot3_496Parts.Part031

namespace Levine.ChartWalshPrice.SignedPivot3_496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(6, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_496
