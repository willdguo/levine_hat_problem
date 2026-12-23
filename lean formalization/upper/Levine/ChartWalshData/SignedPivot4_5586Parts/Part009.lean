import Levine.ChartWalshData.SignedPivot4_5586Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 5586 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0, 1], [(7, 4), (6, 7), (6, 5), (6, 4), (6, 3), (5, 4), (4, 7), (4, 5), (4, 0), (2, 3), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 5586 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(6, 7), (6, 5), (6, 3), (4, 7), (4, 5), (4, 0), (2, 3), (2, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5586
