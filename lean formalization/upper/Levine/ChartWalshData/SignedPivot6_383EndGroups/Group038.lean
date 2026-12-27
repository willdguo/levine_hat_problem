import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group037

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_3_ok : Payments.tinyCheck 6 scheme65 (pool.extend plan 65) paidTiny65_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny65_3_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) (Payments.tinyMask paidTiny65_3) :=
  Payments.tinyPaid paidTiny65_3 paidTiny65_3_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny65_4 : Payments.Tiny := [
  (0, [245642, 245649, 245679, 253463, 257413, 257431, 257453, 257455, 257471, 260401, 261617, 261809]),
  (24, [22447, 62757, 70519, 78794, 78837, 90755, 90759, 90795, 90811, 90952, 91004, 94918, 94961, 94970, 106891, 106935, 111050, 111094, 115190, 155203, 159371, 159415, 163530, 163574, 163597, 175495, 175511, 175547, 175551, 179654, 179661, 179706, 187467, 187783, 187784, 195830, 203607, 216030, 256340]),
  (14, [18417, 30433, 37686, 50637, 50678, 58097, 70308, 70327, 70958, 70970, 90971, 91369, 95025, 108529, 127245, 127286, 175180, 175199, 179092, 182867, 183754, 187803, 212364, 216139, 216159, 260362, 261780]),
  (16, [71287, 79605, 87899, 96241, 103551, 128465, 128505, 204375, 236639, 244957, 253275, 261593]),
  (4, [30454, 244170])]

end Levine.ChartWalshPrice.SignedPivot6_383
