import Levine.ChartWalshData.SignedPivot4_66Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_66

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 66 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_66


namespace Levine.ChartWalshPrice.SignedPivot4_66

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 0, 2], [(1, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_66


namespace Levine.ChartWalshPrice.SignedPivot4_66

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 66 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_66


namespace Levine.ChartWalshPrice.SignedPivot4_66

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 0, 2, 1], [(7, 3), (2, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_66
