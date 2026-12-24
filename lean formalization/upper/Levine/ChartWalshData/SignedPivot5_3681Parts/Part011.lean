import Levine.ChartWalshData.SignedPivot5_3681Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 3681 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(7, 8), (7, 3), (6, 8), (6, 3), (5, 4), (4, 5), (5, 4), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 3681 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3681


namespace Levine.ChartWalshPrice.SignedPivot5_3681

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(7, 8), (7, 3), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_3681
