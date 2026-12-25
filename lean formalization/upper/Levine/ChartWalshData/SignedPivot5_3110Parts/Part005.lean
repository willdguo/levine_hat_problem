import Levine.ChartWalshData.SignedPivot5_3110Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1], [(8, 7), (8, 6), (8, 3), (7, 6), (6, 7), (7, 6), (5, 8), (5, 6), (5, 4), (5, 3), (5, 0), (2, 3), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3110


namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3110 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3110


namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(5, 8), (5, 6), (5, 4), (5, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3110


namespace Levine.ChartWalshPrice.SignedPivot5_3110

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 3110 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3110
