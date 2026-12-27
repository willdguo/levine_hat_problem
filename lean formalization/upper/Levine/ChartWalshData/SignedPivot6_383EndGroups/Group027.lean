import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group026

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny57_3_ok : Payments.tinyCheck 6 scheme57 (pool.extend plan 57) paidTiny57_3 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny57_3_paid : Payments.Paid rotation6 scheme57 (pool.extend plan 57) (Payments.tinyMask paidTiny57_3) :=
  Payments.tinyPaid paidTiny57_3 paidTiny57_3_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny57_4 : Payments.Tiny := [
  (0, [6966, 40815, 51318, 55195, 56755, 59638, 61103, 73135, 73455, 95814, 98159, 103878, 106839, 107973, 109439, 109487, 109615, 110447, 110573, 118191, 120006, 121455, 121910, 128070, 128905, 130465, 153523, 155035, 160438, 173999, 185967, 204742, 205183, 206191, 206317, 206383, 207703, 208837, 214646, 214959, 220870, 226998, 227233, 228745, 228934, 234351, 234735, 235439, 239094, 254639, 259439, 261190]),
  (16, [73198, 97390, 106478, 122606, 130670, 202222, 210286, 212806, 218350, 226414, 236998, 259694]),
  (6, [31601, 55793, 85937, 126257, 152561, 192881, 223025, 247217]),
  (15, [14229, 106965, 179605, 207829])]

end Levine.ChartWalshPrice.SignedPivot6_383
