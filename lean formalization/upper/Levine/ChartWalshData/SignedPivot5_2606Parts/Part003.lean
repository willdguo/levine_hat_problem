import Levine.ChartWalshData.SignedPivot5_2606Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_2606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2606 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2606


namespace Levine.ChartWalshPrice.SignedPivot5_2606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 1, 0], [(8, 6), (8, 5), (7, 6), (7, 5), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2606


namespace Levine.ChartWalshPrice.SignedPivot5_2606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 2606 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2606


namespace Levine.ChartWalshPrice.SignedPivot5_2606

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 6), (8, 5), (7, 6), (7, 5), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_2606
