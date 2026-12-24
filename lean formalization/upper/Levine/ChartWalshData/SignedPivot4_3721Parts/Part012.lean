import Levine.ChartWalshData.SignedPivot4_3721Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3721 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(7, 6), (6, 7), (7, 6), (2, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3721 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3721


namespace Levine.ChartWalshPrice.SignedPivot4_3721

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1, 0, 3], [(7, 6), (6, 7), (7, 6), (2, 3), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_3721
