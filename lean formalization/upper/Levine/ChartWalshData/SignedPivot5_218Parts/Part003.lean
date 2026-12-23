import Levine.ChartWalshData.SignedPivot5_218Parts.Part002

namespace Levine.ChartWalshPrice.SignedPivot5_218

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 218 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_218


namespace Levine.ChartWalshPrice.SignedPivot5_218

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (5, 6), (6, 5), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_218


namespace Levine.ChartWalshPrice.SignedPivot5_218

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 218 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_218


namespace Levine.ChartWalshPrice.SignedPivot5_218

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (5, 6), (6, 5), (1, 3), (1, 2), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot5_218
