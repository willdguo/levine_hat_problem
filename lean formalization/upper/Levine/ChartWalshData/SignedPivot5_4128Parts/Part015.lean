import Levine.ChartWalshData.SignedPivot5_4128Parts.Part014

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 3], [(7, 4), (6, 8), (6, 5), (6, 1), (4, 7), (7, 4), (3, 2), (3, 1), (0, 2), (0, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_4128

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4128) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4128

namespace Levine.ChartWalshPrice.SignedPivot5_4128

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_4128
