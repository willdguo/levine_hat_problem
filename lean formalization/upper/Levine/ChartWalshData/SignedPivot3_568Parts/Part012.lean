import Levine.ChartWalshData.SignedPivot3_568Parts.Part011

namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 3 568 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 3 568) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 3 568 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns3 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_568


namespace Levine.ChartWalshPrice.SignedPivot3_568

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩]

end Levine.ChartWalshPrice.SignedPivot3_568
