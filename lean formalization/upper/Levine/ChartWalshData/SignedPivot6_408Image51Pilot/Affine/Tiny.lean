import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Affine
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(1, [23256, 65105, 65170, 105449, 105749, 209304, 226994, 228945, 234953, 239050, 240586]), (6, [83601, 103178]), (5, [241561]), (21, [181902]), (23, [253530])]
theorem tiny_ok : Payments.tinyCheck 6 scheme51 (pool.extend plan 51) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Affine
