import Levine.ChartWalshData.SignedPivot4_947Parts.Part039

namespace Levine.ChartWalshPrice.SignedPivot4_947

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 5), (6, 5), (6, 3), (6, 2), (1, 3), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_947
