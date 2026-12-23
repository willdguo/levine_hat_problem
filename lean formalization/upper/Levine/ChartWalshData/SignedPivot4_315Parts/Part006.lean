import Levine.ChartWalshData.SignedPivot4_315Parts.Part005

namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3, 1, 0], [(7, 6), (5, 4), (4, 5), (5, 4), (2, 3), (2, 0), (1, 3), (1, 0)]⟩,
  ⟨[1], [(7, 6), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 2, 3, 1, 2, 3, 0, 1, 0, 2, 3, 1, 2, 3, 0], [(2, 1), (1, 3), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[3, 1, 0, 2, 3, 0, 1, 0, 2, 1, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 0), (5, 4), (4, 5), (5, 4), (3, 2), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0)]⟩,
  ⟨[1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3, 1], [(7, 3), (2, 3), (1, 3), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 2, 3, 0, 1, 2, 3, 1, 0, 2, 3], [(7, 6), (7, 3), (5, 4), (4, 5), (5, 4), (2, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 6), (7, 5), (7, 4), (7, 2), (7, 1), (3, 2), (2, 3), (2, 1), (2, 0), (3, 2), (1, 0), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 1, 0, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 3, 0, 1, 3], [(7, 5), (7, 4), (7, 2), (7, 1), (5, 4), (4, 5), (5, 4), (3, 1), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3), (0, 3), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[0, 3, 1, 2, 3, 0, 1, 0, 2, 3, 0, 1, 3, 0], [(7, 6), (7, 5), (7, 4), (7, 0), (3, 1), (3, 0), (2, 3), (2, 1), (2, 0), (3, 2), (1, 3)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 315) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_315


namespace Levine.ChartWalshPrice.SignedPivot4_315

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 315 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_315
