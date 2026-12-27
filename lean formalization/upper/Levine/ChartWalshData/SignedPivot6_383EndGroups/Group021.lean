import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group020

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny56_3_ok : Payments.tinyCheck 6 scheme56 (pool.extend plan 56) paidTiny56_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny56_3_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) (Payments.tinyMask paidTiny56_3) :=
  Payments.tinyPaid paidTiny56_3 paidTiny56_3_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny56_4 : Payments.Tiny := [
  (1, [185654, 185719, 185914, 185979, 186554, 187796, 187861, 187887, 188056, 188121, 209311, 209674, 209685, 210527, 210551, 211210, 211261, 211895, 233526, 233591, 234250, 234298, 234363, 234637, 234660, 234700, 234709, 234725, 234743, 234763, 234826, 235432, 235497, 235668, 235733, 236426, 236440, 236456, 236505, 236550, 236591, 236615, 236654, 236663, 236969, 237032, 237322, 237387, 254026, 254391, 254454, 254651, 254714, 255178, 255245, 255263, 255269, 255287, 255332, 255350, 255529, 255535, 255592, 256277]),
  (1, [256303, 256340, 256523, 256537, 256586, 256600, 257094, 257128, 257146, 257415, 257455, 257478, 257675, 257738, 258058, 258698, 259211, 259274, 259341, 259382, 259404, 259413, 259423, 259447, 259695, 260618, 260683, 261126, 261161, 261224, 261551, 261614]),
  (3, [58581, 61181, 71622, 73198, 94869, 96445, 156925, 159445, 172534, 173999, 174420, 175885, 185967, 186516, 234351, 235502, 236998, 254639, 257108, 258749, 260245]),
  (12, [14229, 15805, 71559, 73135, 178109, 179605, 235439, 236935, 236948])]

end Levine.ChartWalshPrice.SignedPivot6_383
