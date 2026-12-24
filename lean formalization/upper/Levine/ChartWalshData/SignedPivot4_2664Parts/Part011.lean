import Levine.ChartWalshData.SignedPivot4_2664Parts.Part010

namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[2, 1, 3, 1, 2], [(7, 6), (7, 3), (0, 3)]⟩,
  ⟨[0, 1, 3, 1, 0], [(5, 4), (4, 5), (5, 4), (1, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2664) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_2664


namespace Levine.ChartWalshPrice.SignedPivot4_2664

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 2664 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_2664
