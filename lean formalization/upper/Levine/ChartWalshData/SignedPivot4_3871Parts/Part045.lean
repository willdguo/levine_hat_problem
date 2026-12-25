import Levine.ChartWalshData.SignedPivot4_3871Parts.Part044

namespace Levine.ChartWalshPrice.SignedPivot4_3871

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[2, 1, 3, 1, 2], [(7, 6), (7, 3), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_3871
