import Levine.ChartWalshData.SignedPivot5_4255Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 4255 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4255


namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 6), (8, 3), (7, 4), (5, 4), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4255


namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 4255 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4255


namespace Levine.ChartWalshPrice.SignedPivot5_4255

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[1, 2, 3, 0, 1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1], [(8, 6), (8, 5), (8, 3), (7, 6), (7, 4), (7, 2), (7, 1), (5, 8), (8, 5), (4, 8), (4, 6), (4, 5), (4, 3), (4, 2), (5, 4), (3, 2), (3, 1), (2, 3), (1, 3), (3, 1), (0, 3), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4255
