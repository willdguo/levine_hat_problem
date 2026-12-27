import Levine.ChartWalshData.SignedPivot6_61PrefixBatched.Batch003

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem route_ok : Pivot.Spaces.Safe 6 61 route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
def tickets : Array (Pivot.Ticket 6 61) := #[]

def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)

def guard := prices


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
open LocalDoubleCut.Polar.Batch
theorem guard_ok : Pivot.Spaces.Safe 6 61 guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns6 tickets)


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ⟨[], []⟩,
  ⟨[3, 0, 1, 3, 1, 0, 3], [(8, 9), (8, 6), (8, 5), (8, 2), (6, 5), (5, 6), (6, 5), (1, 2), (0, 2)]⟩,
  ⟨[1, 3, 0, 1, 0, 3, 1], [(8, 9), (8, 7), (8, 6), (8, 5), (8, 2), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0], [(8, 7), (6, 5), (5, 6), (6, 5), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 0, 1, 3, 1, 0, 2, 3], [(8, 9), (8, 3), (1, 3), (0, 3)]⟩,
  ⟨[0, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 7), (8, 6), (8, 5), (8, 3), (8, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 6), (8, 5), (8, 3), (8, 2), (6, 5), (5, 6), (6, 5), (1, 3), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(8, 9), (8, 7), (8, 3), (6, 5), (5, 6), (6, 5), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[0, 2, 1, 3, 1, 0, 2], [(7, 9), (7, 3), (1, 3)]⟩,
  ⟨[1, 2, 1, 3, 1, 2, 3, 0, 1, 0, 3, 1], [(8, 9), (8, 7), (8, 6), (8, 5), (8, 2), (7, 9), (7, 3), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 1, 3, 1, 2], [(8, 9), (8, 3), (7, 9), (7, 3), (0, 3)]⟩,
  ⟨[1, 3, 0, 1, 0, 2, 1, 3, 1, 2, 3, 1], [(8, 7), (8, 6), (8, 5), (8, 3), (8, 2), (7, 9), (7, 3), (1, 3), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 1, 2, 1, 3, 1, 2, 3, 0, 1, 0, 3, 1], [(8, 9), (8, 6), (8, 5), (8, 2), (7, 9), (7, 3), (6, 5), (5, 6), (6, 5), (1, 3), (1, 2), (0, 2)]⟩,
  ⟨[2, 1, 3, 1, 0, 2], [(8, 7), (7, 9), (7, 3), (6, 5), (5, 6), (6, 5), (1, 3), (1, 0), (0, 3), (0, 1), (1, 0)]⟩,
  ⟨[2, 1, 3, 1, 2, 3, 0, 1, 3, 1, 0, 3], [(8, 6), (8, 5), (8, 3), (8, 2), (7, 9), (7, 3), (6, 5), (5, 6), (6, 5), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[0, 2, 1, 3, 1, 2], [(8, 9), (8, 7), (8, 3), (7, 9), (7, 3), (6, 5), (5, 6), (6, 5), (1, 3), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 7), (9, 2), (9, 1), (9, 0), (7, 9), (7, 6), (7, 5), (7, 1), (7, 0), (9, 7), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(9, 7), (9, 2), (9, 1), (9, 0), (8, 9), (8, 7), (8, 6), (8, 5), (8, 1), (8, 0), (7, 9), (7, 6), (7, 5), (7, 1), (7, 0), (9, 7), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 1, 0, 3, 1, 0, 3], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (8, 9), (8, 6), (8, 5), (8, 3), (8, 1), (8, 0), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 2), (0, 2)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2)]⟩,
  ⟨[0, 3, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (8, 7), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 7), (9, 2), (9, 1), (9, 0), (8, 7), (7, 9), (7, 6), (7, 5), (7, 1), (7, 0), (9, 7), (6, 5), (5, 6), (6, 5), (3, 2), (3, 1), (3, 0), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(9, 7), (9, 2), (9, 1), (9, 0), (8, 9), (8, 6), (8, 5), (8, 1), (8, 0), (7, 9), (7, 6), (7, 5), (7, 1), (7, 0), (9, 7), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (8, 7), (8, 6), (8, 5), (8, 3), (8, 2), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 0, 1, 3], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (8, 9), (8, 2), (8, 1), (8, 0), (7, 9), (7, 2), (7, 1), (7, 0), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (0, 3)]⟩,
  ⟨[0, 3, 1, 2, 3, 1, 0, 3, 1, 2, 3, 1, 0, 3, 1, 0, 3, 0], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (8, 9), (8, 6), (8, 5), (8, 3), (8, 1), (8, 0), (7, 9), (7, 2), (7, 1), (7, 0), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (0, 2)]⟩,
  ⟨[0, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(9, 7), (9, 6), (9, 5), (9, 1), (9, 0), (8, 6), (8, 5), (8, 3), (8, 2), (6, 5), (5, 6), (6, 5), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (1, 2), (0, 3), (0, 2)]⟩]

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 61) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_61

namespace Levine.ChartWalshPrice.SignedPivot6_61

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot6_61
