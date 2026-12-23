import Levine.ChartWalshData.SignedPivot4_5781Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_5781

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(7, 6), (6, 7), (6, 5), (6, 0), (7, 6), (4, 7), (4, 6), (4, 5), (4, 0), (2, 3), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5781
