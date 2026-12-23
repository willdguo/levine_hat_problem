import Levine.ChartWalshData.SignedPivot4_1951Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_1951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 1951 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1951


namespace Levine.ChartWalshPrice.SignedPivot4_1951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 3, 0, 1, 0, 3, 1, 0, 2, 1], [(7, 6), (6, 7), (6, 5), (7, 6), (5, 7), (5, 6), (6, 5), (2, 3), (3, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1951


namespace Levine.ChartWalshPrice.SignedPivot4_1951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 1951 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1951


namespace Levine.ChartWalshPrice.SignedPivot4_1951

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[1, 2, 3, 0, 1, 0, 2, 3, 1, 0, 2, 3, 1, 0], [(7, 6), (6, 7), (7, 6), (5, 7), (5, 6), (6, 5), (2, 3), (3, 2), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot4_1951
