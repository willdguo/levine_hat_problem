import Levine.ChartWalshData.SignedPivot5_3032Batched.Batch004

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def route := Pivot.Spaces.alternate blockGate signedGate


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 5 3032 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 5 3032) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 3032 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1, 0, 3, 0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3], [(8, 6), (8, 4), (8, 1), (8, 0), (7, 5), (7, 1), (6, 5), (6, 4), (5, 6), (5, 4), (6, 5), (4, 6), (4, 5), (5, 4), (3, 1), (3, 0), (2, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_3032

namespace Levine.ChartWalshPrice.SignedPivot5_3032

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 3032) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_3032
