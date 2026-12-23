import Levine.ChartWalshData.SignedPivot5_259Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_259

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(7, 8), (7, 3), (6, 5), (5, 6), (6, 5), (4, 8), (4, 6), (4, 5), (4, 0), (1, 3), (1, 0)]⟩,
  ⟨[0, 1, 3, 1, 3, 0], [(7, 8), (7, 6), (7, 5), (7, 2), (4, 8), (4, 6), (4, 5), (4, 0), (1, 2), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (5, 6), (6, 5), (1, 3), (1, 2)]⟩,
  ⟨[3, 1, 0, 3, 0, 1, 3], [(7, 8), (7, 6), (7, 4), (7, 1), (5, 8), (5, 6), (5, 4), (5, 0), (2, 1), (2, 0)]⟩,
  ⟨[0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 0], [(7, 6), (7, 4), (7, 3), (7, 1), (6, 4), (4, 6), (6, 4), (2, 3), (2, 1)]⟩,
  ⟨[1], [(5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(6, 8), (6, 5), (6, 4), (6, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(7, 8), (7, 3), (6, 4), (5, 8), (5, 6), (5, 0), (4, 6), (6, 4), (2, 3), (2, 0)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(6, 8), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_259
