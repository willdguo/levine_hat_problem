import Levine.ChartWalshData.SignedPivot6_61PrefixBatched.Batch005

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 61 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3], [(9, 7), (9, 2), (9, 1), (9, 0), (8, 9), (8, 3), (8, 2), (8, 1), (8, 0), (7, 9), (7, 6), (7, 5), (7, 1), (7, 0), (9, 7), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 61 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_61
