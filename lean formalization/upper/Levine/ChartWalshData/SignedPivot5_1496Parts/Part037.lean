import Levine.ChartWalshData.SignedPivot5_1496Parts.Part036

namespace Levine.ChartWalshPrice.SignedPivot5_1496

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(8, 7), (8, 4), (8, 0), (6, 7), (6, 4), (6, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(6, 7), (6, 4), (6, 0), (3, 2), (3, 1), (3, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 4), (8, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1496
