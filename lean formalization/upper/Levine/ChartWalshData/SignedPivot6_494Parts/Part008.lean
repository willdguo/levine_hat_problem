import Levine.ChartWalshData.SignedPivot6_494Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot6_494

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(8, 7), (7, 8), (8, 7), (6, 9), (6, 8), (6, 7), (6, 4), (6, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_494
