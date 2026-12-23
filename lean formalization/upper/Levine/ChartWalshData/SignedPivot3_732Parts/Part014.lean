import Levine.ChartWalshData.SignedPivot3_732Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 732 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(5, 6), (5, 4), (5, 0), (3, 2), (3, 1), (3, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 732 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_732


namespace Levine.ChartWalshPrice.SignedPivot3_732

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 3 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(5, 6), (5, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot3_732
