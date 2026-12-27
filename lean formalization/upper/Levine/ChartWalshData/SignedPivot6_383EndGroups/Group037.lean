import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group036

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk65_2_ok : Payments.check rotation6 scheme65 (pool.extend plan 65) [10] paidBulk65_2 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk65_2_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) paidBulk65_2 :=
  Payments.paid [10] paidBulk65_2_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny65_3 : Payments.Tiny := [
  (0, [4702, 4726, 18378, 30410, 37651, 50657, 54669, 54710, 58068, 61918, 62103, 62106, 62130, 62143, 62721, 62769, 70284, 70303, 70319, 70332, 70470, 70475, 70522, 70923, 70943, 71263, 78838, 79242, 79279, 79289, 79581, 79582, 79606, 87103, 90753, 90775, 90813, 90815, 90953, 90970, 90977, 90994, 90999, 91340, 92037, 92039, 92055, 92077, 92095, 94925, 94986, 95030, 96217, 100210, 103511, 106580, 106893, 106929, 108500, 115185, 118858, 118902, 123213, 123254]),
  (0, [124618, 124655, 124660, 127282, 138927, 139082, 139126, 155263, 155528, 155533, 155574, 159373, 159409, 162806, 163594, 170078, 170102, 175063, 175066, 175090, 175103, 175175, 175188, 175204, 175223, 175489, 175491, 175531, 175549, 179121, 179697, 182902, 183757, 183793, 187462, 187511, 187514, 187785, 187788, 187802, 187809, 187826, 195786, 195829, 200026, 203627, 204415, 212393, 216010, 216058, 216174, 216186, 224077, 224091, 224118, 224458, 224476, 224495, 236663, 244193, 244214, 244958, 244981, 244982])]

end Levine.ChartWalshPrice.SignedPivot6_383
