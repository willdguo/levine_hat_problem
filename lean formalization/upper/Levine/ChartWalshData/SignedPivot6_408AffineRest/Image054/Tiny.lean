import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image054
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(4, [7829, 21705, 22315, 22319, 22323, 22327, 22921, 25426, 36015, 53970, 79241, 81447, 108331, 108335, 108339, 108343, 114319, 142935, 145746, 157463, 157551, 212519, 235279, 236151, 243639, 245326]), (8, [21204, 21708, 23249, 53972, 87244, 220362]), (11, [142809]), (20, [60378])]
theorem tiny_ok : Payments.tinyCheck 6 scheme54 (pool.extend plan 54) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme54 (pool.extend plan 54) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image054
