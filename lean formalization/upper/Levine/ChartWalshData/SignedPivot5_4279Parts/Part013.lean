import Levine.ChartWalshData.SignedPivot5_4279Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 4279 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[2, 1, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 2], [(8, 7), (8, 6), (8, 4), (8, 2), (8, 1), (6, 4), (4, 7), (4, 6), (6, 4), (3, 2), (3, 1), (2, 1), (1, 2), (2, 1), (0, 2), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 4279 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4279


namespace Levine.ChartWalshPrice.SignedPivot5_4279

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 5 :=
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(8, 7), (8, 6), (8, 4), (8, 2), (8, 1), (7, 6), (7, 4), (6, 7), (6, 4), (7, 6), (4, 7), (4, 6), (6, 4), (3, 2), (3, 1), (0, 2), (0, 1)]⟩

end Levine.ChartWalshPrice.SignedPivot5_4279
