import Levine.ChartWalshData.SignedPivot4_984Parts.Part062

namespace Levine.ChartWalshPrice.SignedPivot4_984

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[2], [(7, 5), (5, 7), (7, 5), (3, 2), (2, 3), (3, 2)]⟩,
  ⟨[0, 1, 2, 3, 1, 2, 3, 1, 0], [(7, 5), (6, 3), (6, 2), (5, 7), (7, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_984
