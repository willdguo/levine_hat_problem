import Levine.ChartWalshData.SignedPivot4_1665Parts.Part004

namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 1, 0, 3, 1, 3], [(7, 1), (7, 0), (6, 7), (6, 5), (6, 4), (6, 1), (5, 7), (5, 4), (5, 0), (7, 5), (1, 3), (1, 2), (1, 0), (2, 1), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1665 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[3, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 0], [(7, 5), (7, 3), (7, 2), (6, 5), (6, 3), (6, 2), (5, 7), (5, 4), (5, 3), (5, 2), (5, 1), (2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1665


namespace Levine.ChartWalshPrice.SignedPivot4_1665

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent2_ok : descent2.valid 1665 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1665
