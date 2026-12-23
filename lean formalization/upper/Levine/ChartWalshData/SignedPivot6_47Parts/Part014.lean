import Levine.ChartWalshData.SignedPivot6_47Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot6_47

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 3, 1, 3, 0, 1, 2, 3, 0, 1, 0, 3, 1, 3], [(8, 9), (7, 9), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_47
