import Levine.ChartWalshData.SignedPivot6_59CompactParts.Tail002

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent4 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3, 1, 2], [(9, 7), (9, 2), (9, 1), (9, 0), (8, 9), (8, 3), (8, 2), (8, 1), (8, 0), (9, 8), (7, 9), (7, 5), (7, 4), (7, 3), (7, 2), (7, 1), (9, 7), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (6, 4), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_59

namespace Levine.ChartWalshPrice.SignedPivot6_59

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent4_ok : descent4.valid 59 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_59
