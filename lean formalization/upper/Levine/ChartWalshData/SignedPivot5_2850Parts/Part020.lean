import Levine.ChartWalshData.SignedPivot5_2850Parts.Part019

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(7, 6), (6, 8), (6, 7), (7, 6), (5, 4), (4, 5), (5, 4), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2850) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2850

namespace Levine.ChartWalshPrice.SignedPivot5_2850

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2850
