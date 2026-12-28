import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch013

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk51_8_ok : Payments.check rotation6 scheme51 (pool.extend plan 51) [4] paidBulk51_8 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk51_8_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) paidBulk51_8 :=
  Payments.paid [4] paidBulk51_8_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny51_9 : Payments.Tiny := [
  (33, [4763, 5269, 5915, 12631, 21207, 24919, 41430, 41751, 45526, 49879, 50390, 51139, 53525, 53655, 55116, 58071, 67351, 71052, 74188, 78146, 78594, 82573, 86348, 86680, 86732, 87180, 87835, 88013, 90434, 90572, 90765, 90828, 92099, 94348, 94875, 94978, 96076, 98647, 99010, 99522, 100301, 102860, 110914, 110935, 111319, 111765, 118924, 119244, 119500, 123202, 123596]),
  (36, [140887, 144983, 152769, 156866, 157516, 160961, 160962, 160982, 161601, 161612, 161622, 169174, 169814, 177985, 181847, 185943, 205207, 206038, 206423, 206657, 206668, 206678, 209303, 210519, 210764, 246167, 246977, 246978, 246998, 247383, 247638, 250263, 251074, 251479, 255169, 255809]),
  (37, [22783, 23035, 23287, 23539, 42135, 42822, 45463, 70487, 96891, 97017, 139671, 139734, 141132, 143767, 143830, 145228, 180631, 180694, 184727, 184790, 223052, 227148])]

end Levine.ChartWalshPrice.SignedPivot6_233
