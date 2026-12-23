import Levine.ChartWalshData.SignedPivot5_2889Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ⟨[], []⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(8, 2), (8, 1), (8, 0), (7, 8), (7, 6), (7, 5), (7, 4), (7, 1), (7, 0), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩,
  ⟨[2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3], [(8, 6), (8, 2), (8, 1), (8, 0), (6, 8), (6, 5), (6, 4), (6, 1), (6, 0), (8, 6), (3, 2), (3, 1), (3, 0), (2, 1), (2, 0), (1, 2), (1, 0), (2, 1), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[1, 3, 0, 1, 0, 3, 1], [(8, 6), (7, 8), (7, 5), (7, 4), (7, 2), (6, 8), (6, 5), (6, 4), (6, 2), (8, 6), (1, 0), (0, 2), (0, 1), (1, 0)]⟩,
  ⟨[2, 3, 0, 1, 2, 3, 1, 2, 3, 1, 0, 3], [(8, 6), (7, 5), (7, 4), (7, 3), (7, 2), (6, 8), (6, 5), (6, 4), (6, 2), (8, 6), (5, 4), (4, 5), (5, 4), (1, 3), (1, 2), (0, 3), (0, 2)]⟩,
  ⟨[2, 1, 3, 0, 1, 0, 3, 1, 2], [(7, 8), (7, 6), (7, 3), (5, 4), (4, 5), (5, 4), (1, 0), (0, 3), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 2889) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_2889


namespace Levine.ChartWalshPrice.SignedPivot5_2889

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 5 2889 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot5_2889
