import Levine.ChartWalshData.SignedPivot3_993Parts.Part015

namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 3 993) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 3 993 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns3 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 3) := [
  ⟨[], []⟩,
  ⟨[1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1], [(6, 5), (6, 3), (5, 6), (5, 4), (5, 3), (5, 2), (6, 5), (2, 3), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(6, 5), (6, 2), (6, 1), (5, 6), (5, 3), (5, 2), (6, 5), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 0, 1, 3], [(6, 4), (5, 4), (5, 0), (3, 2), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot3_993


namespace Levine.ChartWalshPrice.SignedPivot3_993

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 993) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot3_993
