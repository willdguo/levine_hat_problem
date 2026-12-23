import Levine.ChartWalshData.SignedPivot5_1999Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 5), (7, 5), (6, 8), (6, 7), (6, 5), (6, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1999


namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1999 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1999


namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3], [(8, 7), (8, 3), (8, 1), (8, 0), (7, 8), (7, 6), (7, 5), (7, 1), (7, 0), (8, 7), (6, 8), (6, 7), (6, 1), (6, 0), (7, 6), (5, 6), (6, 5), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 0), (3, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1999


namespace Levine.ChartWalshPrice.SignedPivot5_1999

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 1999 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1999
