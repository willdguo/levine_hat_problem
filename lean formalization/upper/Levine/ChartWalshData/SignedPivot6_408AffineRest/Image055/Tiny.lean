import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image055
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(0, [38095, 40890, 75211, 77437, 131962, 131963, 132025, 132027, 132463, 132474, 132527, 132537, 132601, 132602, 132719, 132727, 132730, 132783, 132791, 132793, 132853, 132854, 133979, 134010, 134043, 134073, 134105, 134106, 134511, 134522, 134575, 134585, 134605, 134606, 134617, 134618, 134637, 134638, 134734, 134735, 134742, 134746, 134766, 134774, 134797, 134799, 134805, 134809, 134829, 134837, 134869, 134870])]
theorem tiny_ok : Payments.tinyCheck 6 scheme55 (pool.extend plan 55) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme55 (pool.extend plan 55) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image055
