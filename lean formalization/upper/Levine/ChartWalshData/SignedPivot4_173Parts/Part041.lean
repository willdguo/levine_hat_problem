import Levine.ChartWalshData.SignedPivot4_173Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_173

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 5), (7, 4), (7, 2), (7, 1), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_173
