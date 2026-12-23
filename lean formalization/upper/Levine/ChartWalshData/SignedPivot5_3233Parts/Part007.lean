import Levine.ChartWalshData.SignedPivot5_3233Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 0, 2, 1, 3, 1, 2, 3, 0, 1, 0], [(8, 7), (8, 6), (7, 8), (7, 6), (7, 1), (8, 7), (6, 8), (6, 7), (6, 5), (6, 1), (7, 6), (4, 5), (2, 3), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3233) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_3233


namespace Levine.ChartWalshPrice.SignedPivot5_3233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 3233 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_3233
