import Levine.ChartWalshData.SignedPivot5_3827Parts.Part032

namespace Levine.ChartWalshPrice.SignedPivot5_3827

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(8, 4), (7, 6), (7, 4), (6, 8), (6, 7), (6, 4), (7, 6), (5, 8), (5, 7), (5, 6), (5, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 3, 0], [(8, 5), (8, 4), (8, 0), (7, 6), (7, 5), (7, 4), (7, 0), (6, 8), (6, 7), (6, 5), (6, 4), (6, 0), (7, 6), (5, 8), (5, 7), (5, 6), (5, 0), (4, 8), (4, 7), (4, 6), (4, 0), (1, 0)]⟩,
  ⟨[1, 0, 3, 0, 1], [(8, 7), (8, 6), (7, 8), (7, 6), (7, 5), (8, 7), (6, 8), (6, 7), (6, 5), (7, 6), (4, 8), (4, 7), (4, 6), (4, 0), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3827
