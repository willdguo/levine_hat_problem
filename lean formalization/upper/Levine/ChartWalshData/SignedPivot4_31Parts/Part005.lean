import Levine.ChartWalshData.SignedPivot4_31Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_31


namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 31 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_31


namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 5), (5, 6), (6, 5), (1, 3), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_31


namespace Levine.ChartWalshPrice.SignedPivot4_31

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 31 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_31
