import Levine.ChartWalshData.SignedPivot5_4311Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0], [(8, 7), (8, 6), (8, 4), (8, 0), (7, 6), (7, 4), (6, 7), (6, 5), (6, 4), (7, 6), (4, 7), (4, 6), (6, 4), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 4311 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 6), (8, 4), (8, 0), (7, 5), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 4311 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4311
