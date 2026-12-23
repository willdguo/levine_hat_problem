import Levine.ChartWalshData.SignedPivot6_444CompactParts.Tail001

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 1, 3], [(9, 6), (8, 9), (8, 7), (8, 6), (8, 5), (8, 4), (8, 0), (7, 9), (7, 6), (9, 7), (6, 9), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_444

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 444 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_444

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent3 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1, 0], [(9, 7), (9, 6), (8, 6), (7, 9), (7, 6), (9, 7), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (2, 1), (2, 0), (1, 3), (1, 2), (2, 1), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_444

namespace Levine.ChartWalshPrice.SignedPivot6_444

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent3_ok : descent3.valid 444 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_444
