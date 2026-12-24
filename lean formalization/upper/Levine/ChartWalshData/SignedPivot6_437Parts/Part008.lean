import Levine.ChartWalshData.SignedPivot6_437Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot6_437

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[1], [(8, 7), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(9, 7), (9, 5), (9, 4), (9, 0), (8, 7), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 7), (9, 5), (9, 4), (9, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(9, 7), (9, 5), (9, 4), (9, 0), (8, 7), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (2, 0), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(8, 7), (6, 7), (6, 5), (6, 4), (6, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(9, 7), (9, 5), (9, 4), (9, 0), (6, 7), (6, 5), (6, 4), (6, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_437
