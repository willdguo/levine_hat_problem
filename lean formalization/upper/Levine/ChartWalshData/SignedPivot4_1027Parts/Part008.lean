import Levine.ChartWalshData.SignedPivot4_1027Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(7, 3), (7, 2), (1, 3), (1, 2)]⟩,
  ⟨[2], [(6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2)]⟩,
  ⟨[0, 1, 2, 3, 1, 2, 3, 1, 0], [(7, 3), (7, 2), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1027) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_1027

namespace Levine.ChartWalshPrice.SignedPivot4_1027

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_1027
