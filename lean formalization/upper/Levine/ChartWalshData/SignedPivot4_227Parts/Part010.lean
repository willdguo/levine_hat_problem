import Levine.ChartWalshData.SignedPivot4_227Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1, 3, 0, 1, 0, 3, 1], [(7, 6), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3], [(2, 1), (2, 0), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 0, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 0, 1], [(7, 6), (2, 3), (2, 1), (1, 3), (1, 2), (1, 0), (2, 1), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 227) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_227

namespace Levine.ChartWalshPrice.SignedPivot4_227

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_227
