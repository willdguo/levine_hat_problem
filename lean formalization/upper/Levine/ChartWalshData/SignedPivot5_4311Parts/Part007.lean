import Levine.ChartWalshData.SignedPivot5_4311Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0], [(8, 7), (8, 6), (8, 4), (8, 0), (7, 6), (7, 4), (6, 7), (6, 5), (6, 4), (7, 6), (4, 7), (4, 6), (6, 4), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[1], [(7, 6), (6, 7), (6, 4), (7, 6), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 1, 2, 1, 0, 3, 1, 2, 3, 0, 1, 0, 2], [(6, 4), (4, 7), (4, 6), (6, 4), (3, 2), (3, 1), (2, 1), (1, 2), (2, 1)]⟩,
  ⟨[0, 1, 2, 3, 1, 0, 3, 0, 1, 2, 3, 1, 0], [(7, 6), (7, 4), (6, 7), (6, 4), (7, 6), (4, 7), (4, 6), (6, 4), (3, 2), (3, 1)]⟩,
  ⟨[0, 2, 3, 0, 1, 0, 2, 3, 0, 1, 0, 2, 3, 0, 1], [(8, 7), (8, 6), (8, 4), (8, 0), (7, 5), (6, 5), (6, 4), (4, 7), (4, 6), (6, 4), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(8, 7), (8, 6), (8, 4), (8, 0), (7, 6), (6, 7), (6, 5), (6, 4), (7, 6), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 7), (8, 6), (8, 4), (8, 0), (7, 5), (6, 5), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4311) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_4311


namespace Levine.ChartWalshPrice.SignedPivot5_4311

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 4311 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_4311
