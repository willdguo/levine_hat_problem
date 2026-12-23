import Levine.ChartWalshData.SignedPivot6_427Parts.Part042

namespace Levine.ChartWalshPrice.SignedPivot6_427

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 1, 0, 3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 0, 2], [(9, 6), (9, 5), (9, 4), (9, 0), (8, 9), (8, 6), (8, 5), (8, 4), (8, 0), (9, 8), (7, 9), (7, 6), (7, 2), (7, 1), (7, 0), (6, 9), (6, 8), (6, 5), (6, 4), (6, 0), (8, 6), (3, 2), (3, 1), (3, 0), (2, 3), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_427
