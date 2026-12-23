import Levine.ChartWalshData.SignedPivot5_2297Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot5_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 5), (8, 2), (6, 7), (6, 3), (6, 2), (1, 2), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2297

namespace Levine.ChartWalshPrice.SignedPivot5_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2297) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2297

namespace Levine.ChartWalshPrice.SignedPivot5_2297

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2297
