import Levine.ChartWalshData.SignedPivot6_361Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot6_361

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(9, 6), (6, 9), (9, 6), (5, 4), (4, 5), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_361
