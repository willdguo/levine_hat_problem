import Levine.ChartWalshData.SignedPivot4_235Parts.Part023

namespace Levine.ChartWalshPrice.SignedPivot4_235

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 6), (7, 5), (7, 3), (7, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_235
