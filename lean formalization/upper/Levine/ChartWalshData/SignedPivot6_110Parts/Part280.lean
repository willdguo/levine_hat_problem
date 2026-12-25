import Levine.ChartWalshData.SignedPivot6_110Parts.Part279

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1], [(9, 7), (9, 5), (9, 1), (9, 0), (7, 9), (7, 8), (7, 5), (7, 4), (7, 3), (7, 1), (7, 0), (5, 9), (5, 8), (5, 7), (5, 3), (5, 1), (5, 0), (7, 5), (4, 5), (5, 4), (3, 1), (3, 0), (2, 0), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_110
