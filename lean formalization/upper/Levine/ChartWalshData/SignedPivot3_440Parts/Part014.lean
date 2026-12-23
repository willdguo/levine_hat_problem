import Levine.ChartWalshData.SignedPivot3_440Parts.Part013

namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 3 440 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns3 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3], [(6, 1), (5, 4), (4, 5), (5, 4), (3, 1), (3, 0), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 440) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_440


namespace Levine.ChartWalshPrice.SignedPivot3_440

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot3_440
