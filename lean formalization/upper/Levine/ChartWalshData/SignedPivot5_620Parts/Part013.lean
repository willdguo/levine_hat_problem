import Levine.ChartWalshData.SignedPivot5_620Parts.Part012

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(6, 7), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_620

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 620) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_620

namespace Levine.ChartWalshPrice.SignedPivot5_620

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_620
