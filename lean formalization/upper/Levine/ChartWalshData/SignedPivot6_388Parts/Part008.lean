import Levine.ChartWalshData.SignedPivot6_388Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot6_388

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(9, 5), (9, 4), (9, 0), (8, 6), (7, 9), (7, 6), (7, 5), (7, 1), (7, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[1, 2, 1, 3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2], [(9, 6), (9, 5), (9, 4), (9, 3), (9, 2), (9, 1), (8, 7), (6, 9), (6, 5), (6, 3), (6, 2), (9, 6), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 3), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_388
