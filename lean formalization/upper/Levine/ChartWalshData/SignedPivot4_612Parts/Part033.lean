import Levine.ChartWalshData.SignedPivot4_612Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot4_612

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 1), (7, 0), (5, 6), (3, 1), (3, 0), (2, 1), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_612
