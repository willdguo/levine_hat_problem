import Levine.ChartWalshData.SignedPivot6_110Parts.Part275

namespace Levine.ChartWalshPrice.SignedPivot6_110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 2, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3], [(9, 8), (9, 5), (9, 3), (9, 2), (9, 0), (8, 9), (8, 7), (8, 4), (8, 2), (8, 0), (9, 8), (7, 9), (7, 8), (7, 4), (7, 2), (7, 0), (8, 7), (5, 7), (5, 4), (7, 5), (4, 7), (7, 4), (3, 1), (2, 3), (2, 0), (3, 2), (1, 2), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_110
