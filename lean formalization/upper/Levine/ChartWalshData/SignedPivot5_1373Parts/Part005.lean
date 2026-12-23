import Levine.ChartWalshData.SignedPivot5_1373Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(8, 5), (7, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1373


namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1373 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1373


namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 5), (7, 6), (7, 5), (6, 8), (6, 7), (6, 5), (6, 2), (7, 6), (1, 3), (1, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1373


namespace Levine.ChartWalshPrice.SignedPivot5_1373

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 1373 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1373
