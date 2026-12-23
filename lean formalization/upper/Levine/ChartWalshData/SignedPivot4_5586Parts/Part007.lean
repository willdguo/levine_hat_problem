import Levine.ChartWalshData.SignedPivot4_5586Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 5586 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[1, 0, 2, 1, 3, 1, 2, 3, 0, 1], [(6, 7), (6, 5), (6, 3), (4, 7), (4, 5), (4, 0), (2, 3), (2, 0)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(7, 5), (5, 7), (5, 0), (7, 5), (2, 3), (2, 0), (1, 3), (1, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(7, 5), (6, 7), (6, 3), (5, 7), (5, 0), (7, 5), (4, 7), (4, 5), (4, 0), (1, 3), (1, 0)]⟩,
  ⟨[1], [(7, 4), (5, 4), (2, 1), (1, 2), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 5586) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_5586


namespace Levine.ChartWalshPrice.SignedPivot4_5586

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_5586
