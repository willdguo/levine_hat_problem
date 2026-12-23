import Levine.ChartWalshData.SignedPivot5_3825Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 0, 2, 1, 3, 1, 0, 2, 1, 3, 0], [(8, 7), (8, 5), (8, 4), (8, 0), (7, 8), (7, 6), (7, 5), (7, 4), (7, 0), (8, 7), (6, 5), (6, 4), (6, 0), (5, 8), (5, 7), (5, 6), (5, 0), (4, 8), (4, 7), (4, 6), (4, 0), (2, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3825


namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 3825 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3825


namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1], [(8, 7), (8, 5), (7, 8), (7, 6), (7, 5), (8, 7), (6, 5), (4, 8), (4, 7), (4, 6), (4, 0), (2, 3), (2, 0), (1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3825


namespace Levine.ChartWalshPrice.SignedPivot5_3825

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 3825 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3825
