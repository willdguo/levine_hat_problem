import Levine.ChartWalshData.SignedPivot6_427Parts.Part040

namespace Levine.ChartWalshPrice.SignedPivot6_427

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(7, 8), (7, 5), (7, 4), (7, 2), (7, 1), (6, 8), (6, 5), (6, 4), (6, 0), (3, 2), (3, 1), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_427
