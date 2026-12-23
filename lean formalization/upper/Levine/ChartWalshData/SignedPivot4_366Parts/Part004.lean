import Levine.ChartWalshData.SignedPivot4_366Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 2], [(7, 5), (7, 3), (6, 5), (1, 3), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_366


namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 366 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_366


namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 1, 2, 3, 0, 1, 3, 1, 0, 2, 3, 1], [(7, 5), (7, 3), (6, 5), (2, 3), (1, 3), (1, 0), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_366


namespace Levine.ChartWalshPrice.SignedPivot4_366

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 366 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_366
