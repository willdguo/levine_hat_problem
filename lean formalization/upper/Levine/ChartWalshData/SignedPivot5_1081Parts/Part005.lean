import Levine.ChartWalshData.SignedPivot5_1081Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 7), (7, 8), (7, 6), (8, 7), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1081


namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1081 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1081


namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 6), (6, 8), (6, 7), (7, 6), (2, 3), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1081


namespace Levine.ChartWalshPrice.SignedPivot5_1081

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 1081 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1081
