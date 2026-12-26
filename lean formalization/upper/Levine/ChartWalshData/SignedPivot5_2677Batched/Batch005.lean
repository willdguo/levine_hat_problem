import Levine.ChartWalshData.SignedPivot5_2677Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 5 2677 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 5 2677) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2677 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 1, 3, 1, 0], [(8, 7), (7, 8), (7, 5), (8, 7), (6, 5), (1, 2)]⟩,
  ⟨[2, 1, 3, 1, 2], [(6, 8), (6, 7), (6, 3), (0, 3)]⟩,
  ⟨[0, 1, 3, 1, 0, 2, 1, 3, 1, 2], [(8, 7), (7, 8), (7, 5), (8, 7), (6, 8), (6, 7), (6, 5), (6, 3), (1, 2), (0, 3)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(8, 7), (7, 8), (8, 7), (1, 3)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 5), (7, 5), (6, 5), (1, 3), (1, 2)]⟩,
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 7), (7, 8), (8, 7), (6, 8), (6, 7), (6, 3), (1, 3), (0, 3)]⟩,
  ⟨[0, 1, 2, 3, 1, 2, 3, 0, 1, 0, 3, 1, 2], [(8, 5), (7, 5), (6, 8), (6, 7), (6, 5), (6, 3), (1, 3), (1, 2), (0, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2677) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2677

namespace Levine.ChartWalshPrice.SignedPivot5_2677

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2677
