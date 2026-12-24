import Levine.ChartWalshData.SignedPivot4_4228Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(6, 5), (6, 4), (5, 4), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4228) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4228

namespace Levine.ChartWalshPrice.SignedPivot4_4228

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_4228
