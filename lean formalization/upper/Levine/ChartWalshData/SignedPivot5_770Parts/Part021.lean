import Levine.ChartWalshData.SignedPivot5_770Parts.Part020

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[2, 3, 0, 1, 2, 3, 1, 0, 2, 3], [(8, 6), (8, 3), (6, 8), (6, 4), (6, 3), (6, 1), (8, 6), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 770) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_770

namespace Levine.ChartWalshPrice.SignedPivot5_770

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_770
