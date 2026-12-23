import Levine.ChartWalshData.SignedPivot3_96Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(6, 5), (1, 3), (1, 2)]⟩,
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(6, 5), (6, 3), (1, 2), (0, 3)]⟩,
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(6, 3), (1, 3), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 96) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_96


namespace Levine.ChartWalshPrice.SignedPivot3_96

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 3 96 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot3_96
