import Levine.ChartWalshData.SignedPivot6_439Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_439

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(8, 9), (6, 7), (6, 5), (6, 4), (6, 0), (3, 2), (3, 1), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_439
