import Levine.ChartWalshData.SignedPivot4_4404Parts.Part006

namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 4) := [
  ⟨[], []⟩,
  ⟨[0, 1, 0, 2, 3, 1, 2, 3, 1, 0, 3, 1, 3], [(7, 3), (7, 1), (4, 7), (4, 3), (4, 2), (4, 1), (3, 1), (2, 3), (1, 3), (3, 1), (0, 2), (0, 1)]⟩,
  ⟨[0, 1, 2, 3, 0, 1, 3, 0, 1, 2, 3, 1, 0, 3, 1, 0, 2, 3, 1, 0], [(7, 3), (7, 2), (7, 0), (6, 4), (4, 6), (6, 4), (3, 2), (3, 1), (2, 3), (1, 2), (1, 0), (2, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(7, 0), (6, 7), (6, 1), (6, 0), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩,
  ⟨[2, 1, 3, 0, 1, 0, 2, 3, 1, 0, 3, 0], [(7, 3), (7, 1), (6, 7), (6, 4), (6, 3), (4, 6), (6, 4), (3, 0), (2, 3), (2, 0), (1, 2), (2, 1), (0, 3), (0, 2), (2, 0)]⟩,
  ⟨[1, 2, 3, 0, 1, 0, 2, 1, 3, 1], [(6, 4), (6, 2), (6, 1), (4, 7), (4, 6), (4, 2), (6, 4), (3, 0), (2, 3), (2, 0), (3, 2), (1, 2), (2, 1), (0, 3), (0, 1), (1, 0)]⟩]

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 4404) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot4_4404


namespace Levine.ChartWalshPrice.SignedPivot4_4404

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem guard_ok : Pivot.Spaces.Safe 4 4404 guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

end Levine.ChartWalshPrice.SignedPivot4_4404
