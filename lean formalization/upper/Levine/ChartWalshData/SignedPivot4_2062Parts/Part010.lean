import Levine.ChartWalshData.SignedPivot4_2062Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 1, 3], [(7, 5), (7, 4), (7, 2), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 2062 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1, 0], [(7, 6), (7, 3), (5, 4), (4, 5), (5, 4), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2062


namespace Levine.ChartWalshPrice.SignedPivot4_2062

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 2062 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2062
