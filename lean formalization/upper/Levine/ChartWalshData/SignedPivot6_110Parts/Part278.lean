import Levine.ChartWalshData.SignedPivot6_110Parts.Part277

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(9, 8), (9, 4), (9, 3), (9, 2), (9, 1), (8, 9), (8, 5), (8, 4), (8, 2), (8, 1), (9, 8), (7, 9), (7, 8), (7, 5), (7, 4), (7, 2), (7, 1), (8, 7), (5, 9), (5, 8), (5, 4), (5, 2), (5, 1), (8, 5), (4, 9), (4, 8), (4, 7), (4, 2), (4, 1), (7, 4), (3, 2), (3, 0), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_110
