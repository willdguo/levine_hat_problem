import Levine.ChartWalshData.SignedPivot5_3844Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3844 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3844


namespace Levine.ChartWalshPrice.SignedPivot5_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 7), (7, 8), (7, 5), (7, 4), (7, 2), (8, 7), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3844


namespace Levine.ChartWalshPrice.SignedPivot5_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 3844 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3844


namespace Levine.ChartWalshPrice.SignedPivot5_3844

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 3, 1, 0, 3, 0], [(8, 7), (8, 6), (8, 5), (8, 3), (7, 8), (7, 3), (6, 7), (6, 5), (7, 6), (5, 8), (5, 6), (5, 3), (5, 2), (5, 0), (4, 7), (4, 6), (4, 0), (6, 4), (2, 3), (1, 2), (1, 0), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3844
