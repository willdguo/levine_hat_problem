import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288
theorem descent0_ok : descent0.valid 408 = true := by kernel_check_true

def descent1 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0], [(9, 8), (9, 7), (9, 5), (9, 4), (9, 0), (8, 6), (7, 6), (3, 2), (3, 1), (3, 0), (2, 1), (1, 2), (1, 0), (2, 1)]⟩
theorem descent1_ok : descent1.valid 408 = true := by kernel_check_true

def descent2 : GraphCutSpan.Fixed.Symmetry.Action 6 :=
  ⟨[0, 2, 3, 1, 0, 2, 3, 1, 2, 3, 0, 1, 2, 3, 0, 1], [(9, 8), (9, 7), (9, 5), (9, 4), (9, 0), (8, 7), (7, 8), (7, 6), (8, 7), (5, 4), (4, 5), (5, 4), (3, 2), (3, 1), (3, 0), (2, 0), (1, 0)]⟩
theorem descent2_ok : descent2.valid 408 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_408
