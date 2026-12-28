import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch061

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_8_ok : Payments.tinyCheck 6 scheme65 (pool.extend plan 65) paidTiny65_8 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_8_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) (Payments.tinyMask paidTiny65_8) :=
  Payments.tinyPaid paidTiny65_8 paidTiny65_8_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny65_9 : Payments.Tiny := [
  (6, [87234, 112460, 128194, 128844, 189634, 189656, 190284, 190296, 200844, 201474, 206680, 226520, 227160, 237975, 246167, 247000]),
  (26, [17602, 42828, 58562, 59212, 209036, 210764, 210776, 250626, 251074, 251096]),
  (59, [69975, 70359, 74455, 78167, 115031, 119511, 123223, 123607]),
  (9, [83138, 108364, 124098, 124748, 152792, 178008]),
  (69, [82263, 90455, 102743, 110935, 143149, 143212]),
  (38, [91330, 95426])]

end Levine.ChartWalshPrice.SignedPivot6_233
