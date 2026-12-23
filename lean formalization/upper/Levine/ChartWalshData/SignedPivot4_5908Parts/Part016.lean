import Levine.ChartWalshData.SignedPivot4_5908Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 5908 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0], [(7, 5), (6, 7), (5, 7), (7, 5), (4, 7), (4, 5), (3, 2), (2, 3), (2, 1), (3, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 5908 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5908


namespace Levine.ChartWalshPrice.SignedPivot4_5908

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(7, 5), (5, 7), (7, 5), (2, 1), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5908
