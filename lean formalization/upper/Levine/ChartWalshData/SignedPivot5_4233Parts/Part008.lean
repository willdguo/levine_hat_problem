import Levine.ChartWalshData.SignedPivot5_4233Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_4233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (6, 8), (6, 7), (7, 6), (2, 3), (1, 3)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(7, 4), (6, 4), (5, 8), (5, 7), (5, 6), (5, 0), (2, 3), (2, 0), (1, 3), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(7, 8), (6, 8), (5, 8), (5, 7), (5, 6), (5, 4), (5, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[1], [(7, 6), (6, 7), (6, 4), (7, 6), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(8, 7), (7, 8), (7, 6), (8, 7), (1, 3)]⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(7, 8), (7, 4), (6, 8), (6, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(7, 6), (6, 8), (6, 7), (6, 4), (7, 6), (5, 8), (5, 7), (5, 6), (5, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(7, 6), (6, 7), (7, 6), (5, 8), (5, 7), (5, 6), (5, 4), (5, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_4233
