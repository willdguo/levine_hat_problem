import Levine.ChartWalshData.SignedPivot6_284Parts.Part000

namespace Levine.ChartWalshPrice.SignedPivot6_284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace Representatives
theorem guard_ok : Pivot.Spaces.Safe 6 284 guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction


end Representatives

end Levine.ChartWalshPrice.SignedPivot6_284


namespace Levine.ChartWalshPrice.SignedPivot6_284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def symmetries : List (Symmetry.Action 6) := [
  ]

end Levine.ChartWalshPrice.SignedPivot6_284


namespace Levine.ChartWalshPrice.SignedPivot6_284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem verified : symmetries.all (Symmetry.Action.valid 284) = true :=
  by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_284


namespace Levine.ChartWalshPrice.SignedPivot6_284

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def guard := Symmetry.guard symmetries Representatives.guard

end Levine.ChartWalshPrice.SignedPivot6_284
