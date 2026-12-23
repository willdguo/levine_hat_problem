import Levine.ChartWalshData.SignedPivot5_2644Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2644 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 6), (8, 5), (8, 3), (8, 2), (7, 6), (7, 5), (7, 3), (7, 2), (1, 3), (1, 2)]⟩,
  ⟨[0, 1, 2, 3, 1, 2, 3, 1, 0], [(8, 6), (8, 5), (8, 3), (8, 2), (7, 6), (7, 5), (7, 3), (7, 2), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2)]⟩,
  ⟨[2], [(6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (3, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2644) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2644


namespace Levine.ChartWalshPrice.SignedPivot5_2644

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2644
