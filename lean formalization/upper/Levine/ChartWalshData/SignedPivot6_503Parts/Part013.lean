import Levine.ChartWalshData.SignedPivot6_503Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot6_503

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0], [(9, 6), (8, 7), (7, 8), (8, 7), (6, 9), (9, 6), (2, 3), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_503
