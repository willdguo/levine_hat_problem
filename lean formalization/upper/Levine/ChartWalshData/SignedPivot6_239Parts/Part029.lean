import Levine.ChartWalshData.SignedPivot6_239Parts.Part028

namespace Levine.ChartWalshPrice.SignedPivot6_239

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(6, 9), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1], [(8, 7), (6, 4), (5, 9), (5, 7), (5, 6), (5, 0), (4, 6), (6, 4), (2, 3), (2, 0), (1, 3)]⟩,
  ⟨[0, 3, 0], [(8, 7), (6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 0), (1, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(8, 9), (8, 7), (8, 3), (6, 5), (5, 6), (6, 5), (4, 9), (4, 7), (4, 6), (4, 5), (4, 0), (1, 3), (1, 0)]⟩,
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(8, 9), (8, 7), (8, 3), (6, 4), (5, 9), (5, 7), (5, 6), (5, 0), (4, 6), (6, 4), (2, 3), (2, 0)]⟩,
  ⟨[0, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(8, 9), (8, 3), (6, 9), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(8, 9), (8, 3), (1, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_239
