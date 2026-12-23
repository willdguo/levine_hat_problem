import Levine.ChartWalshData.SignedPivot5_2803Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot5_2803

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 0, 2], [(8, 7), (7, 8), (7, 5), (8, 7), (6, 5), (4, 5), (2, 0), (1, 3), (0, 2), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2803


namespace Levine.ChartWalshPrice.SignedPivot5_2803

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 2803 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2803


namespace Levine.ChartWalshPrice.SignedPivot5_2803

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 5), (7, 5), (6, 5), (4, 5), (2, 0), (1, 3), (0, 3), (0, 2), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2803


namespace Levine.ChartWalshPrice.SignedPivot5_2803

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 2803 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2803
