import Levine.ChartWalshData.SignedPivot5_1997Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0, 1, 3, 0], [(8, 6), (8, 2), (8, 1), (8, 0), (7, 8), (7, 6), (7, 5), (7, 4), (7, 2), (7, 0), (8, 7), (5, 6), (6, 5), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1997 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 3, 1, 0, 2, 3, 1, 0, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 6), (8, 5), (8, 2), (7, 8), (7, 6), (7, 4), (7, 2), (7, 1), (6, 5), (5, 6), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0), (2, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_1997


namespace Levine.ChartWalshPrice.SignedPivot5_1997

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 1997 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1997
