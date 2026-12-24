import Levine.ChartWalshData.SignedPivot5_2152Parts.Part008

namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 5 2152 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 5 2152) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2152 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2152


namespace Levine.ChartWalshPrice.SignedPivot5_2152

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 7), (8, 6), (8, 5), (8, 3), (8, 2), (7, 8), (7, 6), (7, 5), (7, 2), (8, 7), (6, 8), (6, 7), (6, 5), (6, 2), (7, 6), (5, 8), (5, 7), (5, 6), (5, 2), (6, 5), (3, 2), (2, 3), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 1, 0], [(8, 3), (8, 2), (7, 6), (7, 3), (7, 2), (6, 8), (6, 7), (6, 5), (6, 2), (7, 6), (1, 3), (1, 2)]⟩,
  ⟨[1, 2, 3, 1, 2, 3, 1], [(8, 7), (7, 8), (7, 6), (7, 5), (7, 3), (8, 7), (6, 5), (6, 3), (6, 2), (5, 8), (5, 7), (5, 6), (5, 2), (6, 5), (3, 2), (2, 3), (3, 2), (0, 3), (0, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2152
