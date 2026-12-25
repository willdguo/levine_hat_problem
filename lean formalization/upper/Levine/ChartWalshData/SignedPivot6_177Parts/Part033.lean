import Levine.ChartWalshData.SignedPivot6_177Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot6_177

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[0, 1, 0, 3, 0, 1, 0], [(7, 9), (7, 8), (7, 6), (7, 4), (7, 1), (6, 4), (4, 6), (6, 4), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_177
