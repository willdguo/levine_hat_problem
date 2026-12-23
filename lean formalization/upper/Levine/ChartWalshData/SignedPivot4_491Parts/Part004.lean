import Levine.ChartWalshData.SignedPivot4_491Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(7, 5), (1, 3), (1, 2), (0, 3), (0, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot4_491


namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 491 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_491


namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 1), (7, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_491


namespace Levine.ChartWalshPrice.SignedPivot4_491

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 491 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_491
