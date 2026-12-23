import Levine.ChartWalshData.SignedPivot6_30Parts.Part079

namespace Levine.ChartWalshPrice.SignedPivot6_30

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_30
