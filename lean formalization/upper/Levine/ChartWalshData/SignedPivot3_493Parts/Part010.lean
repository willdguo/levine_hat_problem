import Levine.ChartWalshData.SignedPivot3_493Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(6, 5), (6, 4), (6, 2), (6, 1), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3], [(6, 1), (5, 4), (4, 5), (5, 4), (3, 1), (3, 0), (2, 0)]⟩,
  ⟨[0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1], [(6, 5), (6, 4), (6, 2), (6, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 493) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_493


namespace Levine.ChartWalshPrice.SignedPivot3_493

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 493 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_493
