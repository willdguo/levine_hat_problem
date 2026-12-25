import Levine.ChartWalshData.SignedPivot5_2654Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_2654

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0], [(8, 5), (7, 5), (1, 2)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 6), (1, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2654
