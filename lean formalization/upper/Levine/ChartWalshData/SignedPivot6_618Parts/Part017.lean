import Levine.ChartWalshData.SignedPivot6_618Parts.Part016

namespace Levine.ChartWalshPrice.SignedPivot6_618

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 3, 1, 0, 2, 3, 0, 1, 3, 0, 1, 2, 3, 1, 3, 0], [(8, 6), (8, 5), (8, 4), (7, 8), (7, 3), (7, 2), (6, 8), (6, 5), (6, 4), (8, 6), (5, 8), (5, 4), (8, 5), (4, 8), (8, 4), (3, 1), (3, 0), (2, 1), (2, 0), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot6_618
