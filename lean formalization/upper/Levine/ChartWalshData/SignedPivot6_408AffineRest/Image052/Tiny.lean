import Levine.ChartWalshData.SignedPivot6_408TinyBatched.Batch012

namespace Levine.ChartWalshPrice.SignedPivot6_408.Image052
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
open GraphCutSpan.Fixed.Symmetry
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 524288

def rows : Payments.Tiny := [(4, [17499, 18302, 19454, 20169, 23487, 30345, 48175, 62743, 64043, 64521, 64565, 74615, 76665, 95314, 97331, 106583, 107273, 115794, 115799, 158729, 161457, 177234, 180157, 201246, 203478, 211978, 218066, 220118, 225841, 226095, 226382, 226418, 227480, 227517, 236855, 237487, 238719, 250322, 252982, 261125, 261177]), (7, [37334, 38111, 38557, 38559, 39859, 74216, 74445, 74566, 74571, 76254, 76510, 77510, 77565, 186019, 204391, 243567, 245431]), (20, [18386, 173743, 201255, 243887, 251320]), (1, [32651, 86794, 103174]), (9, [74200, 75737, 76399]), (6, [74237, 75119, 218744]), (10, [201271])]
theorem tiny_ok : Payments.tinyCheck 6 scheme52 (pool.extend plan 52) rows = true := by kernel_check_true
theorem tiny_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) (Payments.tinyMask rows) :=
  Payments.tinyPaid rows tiny_ok

end Levine.ChartWalshPrice.SignedPivot6_408.Image052
