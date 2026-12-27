import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image064
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(2, [5048, 7885, 21705, 24521, 34159, 36527, 55826, 59006, 63126, 65127, 78153, 92271, 105969, 108109, 109061, 127378, 157261, 160798, 163699, 198214, 198231, 198255, 198262, 198270, 198325, 200649, 212839, 222790, 233874, 234511, 234526, 234534, 234535, 234551, 234889, 235410, 236425, 237238, 238631, 241123, 243823, 253159, 254411, 255573]), (21, [21201, 30089, 59384, 90569, 107214, 107273, 127928, 179879, 180071, 216743])]
theorem tiny_ok : Payments.tinyCheck 6 scheme64 (pool.extend plan 64) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme64 (pool.extend plan 64) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image064
