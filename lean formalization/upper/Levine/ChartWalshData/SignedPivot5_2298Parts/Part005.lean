import Levine.ChartWalshData.SignedPivot5_2298Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 2, 1, 3, 1, 2, 3, 1], [(6, 7), (6, 3), (6, 2), (5, 8), (5, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2298


namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 2298 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2298


namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 7), (6, 3), (6, 2), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2298


namespace Levine.ChartWalshPrice.SignedPivot5_2298

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 2298 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2298
