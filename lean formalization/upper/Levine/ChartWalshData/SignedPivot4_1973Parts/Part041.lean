import Levine.ChartWalshData.SignedPivot4_1973Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot4_1973

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0], [(5, 4), (4, 5), (5, 4), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 1, 3, 1, 2], [(7, 4), (7, 3), (6, 4), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2], [(7, 5), (6, 5), (4, 5), (2, 0), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(7, 4), (6, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 0, 2], [(7, 5), (7, 3), (6, 5), (4, 5), (2, 0), (1, 3), (0, 2), (2, 0)]⟩,
  ⟨[3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 3), (2, 3), (1, 3), (0, 3)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 3), (5, 4), (4, 5), (5, 4), (2, 3), (1, 0), (0, 3), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_1973
