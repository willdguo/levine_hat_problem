import Levine.ChartWalshData.SignedPivot5_1796Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot5_1796

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
theorem guard_ok : Pivot.Spaces.Safe 5 1796 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction


end Representatives

end Levine.ChartWalshPrice.SignedPivot5_1796


namespace Levine.ChartWalshPrice.SignedPivot5_1796

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 5) := [
  ]

end Levine.ChartWalshPrice.SignedPivot5_1796


namespace Levine.ChartWalshPrice.SignedPivot5_1796

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 1796) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot5_1796


namespace Levine.ChartWalshPrice.SignedPivot5_1796

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot5_1796
