import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch026

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk52_8_ok : Payments.check rotation6 scheme52 (pool.extend plan 52) [59] paidBulk52_8 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk52_8_paid : Payments.Paid rotation6 scheme52 (pool.extend plan 52) paidBulk52_8 :=
  Payments.paid [59] paidBulk52_8_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny52_9 : Payments.Tiny := [
  (57, [5791, 5915, 6043, 6093, 9421, 10011, 10060, 10135, 10139, 14156, 14285, 26271, 26444, 30540, 50381, 51149, 55191, 59341, 75596, 79519, 79692, 82263, 82587, 83615, 83863, 83867, 83917, 86683, 87835, 90455, 90779, 91931, 91980, 92109, 94875, 95437, 96076, 96155, 102743, 103629, 104397, 110935, 112535, 112589, 152214, 161559, 169174, 181446, 181462, 182039, 193174, 209558, 210774, 231254, 234134, 234694]),
  (36, [157516, 160962, 169154, 172895, 173249, 192735, 202561, 206657, 206668, 209036, 233612, 233623, 234242, 246167, 246230, 246977, 247628, 250326, 250626, 250647, 251074]),
  (17, [13720, 14168, 21720, 21912, 46488, 46936, 54488, 54680, 58584, 59224, 79256, 87256, 87448, 91352, 91992, 112024, 112472, 120216, 124120, 124760]),
  (39, [23978, 39413, 40295, 40614, 40750, 47479, 48613, 49068, 191359, 191485, 212142, 212898, 220454, 220580, 249711, 249837]),
  (58, [10049, 39868, 47934, 50369, 58561, 59201, 87233, 95425, 96065, 112449, 194750, 195506])]

end Levine.ChartWalshPrice.SignedPivot6_233
