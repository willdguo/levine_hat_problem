import Levine.ChartWalshData.SignedPivot4_2115Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot4_2115

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 2115 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2115


namespace Levine.ChartWalshPrice.SignedPivot4_2115

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(7, 2), (7, 0), (5, 4), (4, 6), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2115


namespace Levine.ChartWalshPrice.SignedPivot4_2115

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 2115 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2115


namespace Levine.ChartWalshPrice.SignedPivot4_2115

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 4 :=
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2], [(7, 2), (7, 0), (5, 6), (4, 6), (3, 2), (3, 0), (1, 2), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot4_2115
