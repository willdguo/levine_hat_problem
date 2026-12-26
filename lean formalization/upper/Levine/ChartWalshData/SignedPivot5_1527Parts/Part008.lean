import Levine.ChartWalshData.SignedPivot5_1527Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_1527

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 7), (8, 6), (8, 1), (8, 0), (5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_1527
