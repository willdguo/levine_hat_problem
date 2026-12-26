import Levine.ChartWalshData.SignedPivot5_2897Batched.Batch006

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem signedGate_ok : Pivot.Spaces.Safe 5 2897 signedGate :=
  Section.Scores.safe patterns5 packets


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def route := Pivot.Spaces.alternate blockGate signedGate


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 5 2897 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 5 2897) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 5 2897 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns5 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_2897

namespace Levine.ChartWalshPrice.SignedPivot5_2897

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[1], [(5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0, 1], [(8, 7), (8, 4), (8, 0), (6, 7), (6, 4), (6, 0), (5, 4), (2, 0), (1, 0)]⟩,
  ⟨[0, 3, 0, 1, 0, 3, 0], [(8, 7), (8, 4), (8, 0), (6, 7), (6, 4), (6, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 3], [(6, 7), (6, 4), (6, 0), (3, 2), (3, 1), (3, 0)]⟩,
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 1, 3, 0, 1, 2], [(6, 7), (6, 4), (6, 0), (5, 4), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 4), (8, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(8, 7), (8, 4), (8, 0), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2897
