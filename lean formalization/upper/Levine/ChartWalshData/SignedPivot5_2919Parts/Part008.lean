import Levine.ChartWalshData.SignedPivot5_2919Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot5_2919

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[2, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(8, 7), (6, 4), (4, 6), (6, 4), (3, 1), (3, 0), (2, 1), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2919

namespace Levine.ChartWalshPrice.SignedPivot5_2919

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2919) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2919

namespace Levine.ChartWalshPrice.SignedPivot5_2919

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2919
