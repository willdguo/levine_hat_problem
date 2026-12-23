import Levine.ChartWalshData.SignedPivot4_2752Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_2752

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1], [(5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[1, 0, 3, 0, 1], [(4, 7), (4, 0), (2, 0)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(5, 7), (5, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 3, 0], [(5, 7), (5, 0), (4, 7), (4, 0), (1, 0)]⟩,
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(6, 7), (6, 3), (4, 7), (4, 0), (2, 3), (2, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 2, 3, 0, 1, 0, 3, 0, 1], [(6, 7), (6, 3), (5, 7), (5, 0), (2, 0), (1, 3), (1, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(6, 7), (6, 3), (5, 7), (5, 0), (4, 7), (4, 0), (1, 3), (1, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(6, 7), (6, 3), (1, 3)]⟩,
  ⟨[1, 0, 2, 1, 3, 1, 0, 2], [(6, 7), (6, 3), (5, 4), (2, 3), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(5, 7), (5, 0), (2, 3), (2, 0), (1, 3), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_2752
