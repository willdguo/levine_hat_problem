import Levine.ChartWalshData.SignedPivot4_5736Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 5736 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0], [(6, 7), (6, 5), (6, 4), (6, 0), (5, 6), (5, 4), (6, 5), (4, 7), (4, 6), (4, 5), (4, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 5736 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5736


namespace Levine.ChartWalshPrice.SignedPivot4_5736

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent4 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(7, 5), (7, 4), (7, 0), (6, 7), (6, 5), (7, 6), (5, 7), (5, 4), (5, 0), (4, 7), (4, 6), (4, 5), (4, 0), (2, 1), (2, 0), (1, 3), (1, 2), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_5736
