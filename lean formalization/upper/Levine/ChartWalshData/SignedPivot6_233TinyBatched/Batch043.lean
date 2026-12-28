import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch042

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk56_2_ok : Payments.check rotation6 scheme56 (pool.extend plan 56) [0] paidBulk56_2 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk56_2_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) paidBulk56_2 :=
  Payments.paid [0] paidBulk56_2_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny56_3 : Payments.Tiny := [
  (4, [13902, 13909, 13935, 14286, 15374, 16270, 16303, 21139, 21180, 22094, 22478, 23950, 24078, 46173, 46670, 47054, 48526, 48654, 49074, 53915, 54862, 54887, 55246, 56334, 56743, 57230, 91772, 92922, 123539, 123547, 123997, 124501, 141262, 149070, 173149, 173646, 173653, 173679, 173684, 174419, 176019, 176047, 180883, 180891, 181863, 182222, 182485, 182493, 182514, 183709, 183719, 184213, 201404, 203485, 203611, 204699, 204701, 204722, 225947, 226397, 236371, 236947, 258707, 259669]),
  (58, [14030, 14158, 22222, 22350, 25235, 25693, 46286, 46414, 54478, 54606, 57255, 78941, 119443, 181351]),
  (41, [124020, 125812, 173180, 174460]),
  (56, [124018, 125682, 181370, 182522])]

end Levine.ChartWalshPrice.SignedPivot6_233
