import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group015

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny55_3_ok : Payments.tinyCheck 6 scheme55 (pool.extend plan 55) paidTiny55_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny55_3_paid : Payments.Paid rotation6 scheme55 (pool.extend plan 55) (Payments.tinyMask paidTiny55_3) :=
  Payments.tinyPaid paidTiny55_3 paidTiny55_3_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny55_4 : Payments.Tiny := [
  (2, [192793, 192856, 192946, 193045, 193108, 193149, 193889, 193931, 193954, 193994, 194183, 194246, 195003, 195066, 195255, 195318, 195417, 195718, 195881, 195944, 196133, 196196, 205309, 206191, 207829, 208711, 208724, 210286, 212806, 220442, 220820, 221359, 221773, 222178, 222943, 223438, 224105, 224285, 224537, 224852, 225275, 232270, 232333, 241933, 242630, 243103, 243540, 244143, 244580, 245053, 245750, 250039, 250123, 250186, 250291, 250375, 250438, 250811, 250857, 250871, 250874, 251047, 251110, 251289]),
  (2, [251352, 251362, 251541, 251567, 251604, 252055, 252307, 252329, 252370, 252392, 252562, 252575, 252581, 252644, 252827, 252890, 253063, 253202, 253243, 253306, 253315, 253378, 253495, 253558, 253583, 253646, 253898, 258749, 260245]),
  (9, [224131, 225104])]

end Levine.ChartWalshPrice.SignedPivot6_383
