import Levine.ChartWalshData.SignedPivot4_224Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 3, 0, 1, 0, 3], [(7, 6), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_224


namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 224 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_224


namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 0, 1, 0, 2, 3, 0, 1, 3, 1, 0, 2, 1], [(7, 6), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (2, 3), (2, 1), (2, 0), (1, 3), (1, 2), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_224


namespace Levine.ChartWalshPrice.SignedPivot4_224

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 224 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_224
