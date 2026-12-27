import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image063
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(19, [19018, 19601, 38346, 38794, 39301, 39884, 74705, 75601, 76102, 77268, 112845, 112854, 117343, 117919]), (1, [46725, 79430, 179852, 212564]), (7, [40622, 75334]), (13, [38533]), (15, [77429])]
theorem tiny_ok : Payments.tinyCheck 6 scheme63 (pool.extend plan 63) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme63 (pool.extend plan 63) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image063
