import Levine.ChartWalshData.SignedPivot4_3305Parts.Part009

namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 4 3305 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns4 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 0, 1, 0, 2, 3, 0, 1, 0, 3, 1, 2], [(6, 4), (2, 1), (1, 3), (1, 2), (2, 1), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3305) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_3305


namespace Levine.ChartWalshPrice.SignedPivot4_3305

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_3305
