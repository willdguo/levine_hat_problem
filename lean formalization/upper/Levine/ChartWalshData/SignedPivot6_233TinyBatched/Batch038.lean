import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch037

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk55_2_ok : Payments.check rotation6 scheme55 (pool.extend plan 55) [0] paidBulk55_2 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk55_2_paid : Payments.Paid rotation6 scheme55 (pool.extend plan 55) paidBulk55_2 :=
  Payments.paid [0] paidBulk55_2_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny55_3 : Payments.Tiny := [
  (3, [14030, 14158, 22222, 22350, 46286, 46414, 54478, 54606, 79054, 79182, 80078, 80206, 80782, 87246, 87374, 88270, 88398, 88590, 112334, 112462, 113166, 113358, 113486, 120526, 120654, 121550, 121678, 121742, 165198, 165582, 173403, 173531, 189646, 190286, 233742, 233877, 234126, 234133, 234702, 234830, 235214, 235342, 258190, 258830, 259278, 259406, 259790, 259918]),
  (4, [48570, 92922, 157267, 173684, 174419, 174427, 175515, 176019, 180637, 180893, 181469, 182493, 183709, 203485, 204701, 209693, 233875, 234164, 235347, 235475, 236245, 236371, 236947, 236949]),
  (42, [25235, 25693, 78941, 113079, 119443, 173687])]

end Levine.ChartWalshPrice.SignedPivot6_233
