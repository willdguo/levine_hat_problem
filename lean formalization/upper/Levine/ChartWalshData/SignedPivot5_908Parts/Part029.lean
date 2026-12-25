import Levine.ChartWalshData.SignedPivot5_908Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot5_908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_908
