import Levine.ChartWalshData.SignedPivot4_316Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 316 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent4 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(7, 6), (7, 5), (7, 4), (7, 3), (7, 0), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_316


namespace Levine.ChartWalshPrice.SignedPivot4_316

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent4_ok : descent4.valid 316 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_316
