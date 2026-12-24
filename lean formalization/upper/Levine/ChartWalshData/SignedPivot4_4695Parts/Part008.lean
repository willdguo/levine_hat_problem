import Levine.ChartWalshData.SignedPivot4_4695Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 4), (7, 0), (6, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4695) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_4695


namespace Levine.ChartWalshPrice.SignedPivot4_4695

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4695 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4695
