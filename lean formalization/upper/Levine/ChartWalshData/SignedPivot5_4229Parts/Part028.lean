import Levine.ChartWalshData.SignedPivot5_4229Parts.Part027

namespace Levine.ChartWalshPrice.SignedPivot5_4229

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1, 2, 1, 3, 1, 2], [(8, 7), (7, 8), (8, 7), (6, 8), (6, 7), (6, 3), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 8), (7, 6), (7, 3), (1, 3)]⟩,
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(8, 7), (8, 6), (8, 3), (7, 8), (7, 6), (7, 3), (6, 8), (6, 7), (6, 3), (5, 4), (2, 3), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 1], [(8, 6), (6, 8), (8, 6), (2, 3)]⟩,
  ⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 3), (7, 8), (8, 7), (6, 7), (7, 6), (5, 4), (2, 3), (2, 1), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0], [(8, 6), (7, 8), (7, 3), (6, 8), (8, 6), (2, 3), (1, 3)]⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 7), (8, 6), (8, 3), (7, 6), (6, 7), (7, 6), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩,
  ⟨[0, 1, 2, 3, 1, 0], [(7, 4), (5, 8), (5, 7), (5, 2), (4, 7), (7, 4), (3, 0), (1, 2), (0, 3), (3, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_4229
