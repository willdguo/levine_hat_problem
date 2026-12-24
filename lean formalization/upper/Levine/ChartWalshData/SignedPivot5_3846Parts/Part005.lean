import Levine.ChartWalshData.SignedPivot5_3846Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(8, 5), (7, 8), (7, 6), (7, 5), (7, 3), (6, 5), (4, 8), (4, 6), (4, 0), (2, 3), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3846 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(8, 5), (7, 8), (7, 6), (7, 5), (7, 3), (6, 5), (5, 8), (5, 6), (5, 4), (5, 0), (4, 8), (4, 6), (4, 5), (4, 0), (5, 4), (2, 3), (2, 0), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3846


namespace Levine.ChartWalshPrice.SignedPivot5_3846

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 3846 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3846
