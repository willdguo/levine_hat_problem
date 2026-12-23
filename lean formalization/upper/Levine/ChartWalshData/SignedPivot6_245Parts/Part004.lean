import Levine.ChartWalshData.SignedPivot6_245Parts.Part003

namespace Levine.ChartWalshPrice.SignedPivot6_245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent0_ok : descent0.valid 245 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_245


namespace Levine.ChartWalshPrice.SignedPivot6_245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 1, 3, 1, 2, 3, 0], [(6, 5), (5, 6), (6, 5), (4, 9), (4, 8), (4, 7), (4, 6), (4, 5), (4, 0), (1, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_245


namespace Levine.ChartWalshPrice.SignedPivot6_245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem descent1_ok : descent1.valid 245 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_245


namespace Levine.ChartWalshPrice.SignedPivot6_245

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 1, 0, 2, 1, 3, 1, 0, 2, 1, 3, 0], [(8, 7), (7, 9), (7, 8), (8, 7), (6, 5), (5, 6), (6, 5), (4, 9), (4, 8), (4, 7), (4, 6), (4, 5), (4, 0), (2, 3), (1, 0)]⟩

end Levine.ChartWalshPrice.SignedPivot6_245
