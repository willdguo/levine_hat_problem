import Levine.ChartWalshData.SignedPivot3_52Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 3), (6, 2), (1, 2), (0, 3)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(1, 3)]⟩,
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(6, 3), (6, 2), (1, 3), (1, 2), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 52) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_52


namespace Levine.ChartWalshPrice.SignedPivot3_52

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 52 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_52
