import Levine.ChartWalshData.SignedPivot6_192Parts.Part067

namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 192 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_192


namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[2, 1, 3, 1, 2], [(9, 8), (8, 9), (9, 8), (7, 9), (7, 8), (7, 3), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_192


namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 192 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_192


namespace Levine.ChartWalshPrice.SignedPivot6_192

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[1, 2, 1, 3, 1, 2], [(9, 8), (8, 9), (9, 8), (7, 9), (7, 8), (7, 3), (5, 4), (4, 5), (5, 4), (2, 1), (1, 2), (2, 1), (0, 3)]⟩

end Levine.ChartWalshPrice.SignedPivot6_192
