import Levine.ChartWalshData.SignedPivot4_4807Parts.Part007

namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 4807 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0], [(5, 4), (4, 7), (4, 5), (5, 4), (3, 2), (2, 3), (2, 1), (3, 2)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 0, 2, 3, 1, 0], [(7, 5), (7, 4), (5, 7), (5, 4), (7, 5), (4, 7), (4, 5), (5, 4), (3, 2), (3, 1), (2, 3), (2, 1), (3, 2), (1, 3), (1, 2), (2, 1)]⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 2], [(7, 5), (5, 7), (5, 4), (7, 5), (2, 1), (1, 3), (1, 2), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4807) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4807


namespace Levine.ChartWalshPrice.SignedPivot4_4807

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_4807
