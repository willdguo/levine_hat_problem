import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group032

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk58_4_ok : Payments.check rotation6 scheme58 (pool.extend plan 58) [18] paidBulk58_4 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk58_4_paid : Payments.Paid rotation6 scheme58 (pool.extend plan 58) paidBulk58_4 :=
  Payments.paid [18] paidBulk58_4_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny58_5 : Payments.Tiny := [
  (2, [5909, 8852, 9615, 13050, 28008, 29652, 46548, 46879, 49148, 57748, 58755, 61946, 71068, 71290, 71622, 78804, 86994, 87016, 87448, 88488, 88507, 88822, 92328, 92348, 96205, 99276, 109480, 109500, 111821, 120006, 120186, 120208, 123865, 124301, 128468, 129768, 157099, 158612, 162810, 173479, 174228, 178426, 194344, 194363, 195944, 205224, 205244, 212685, 218552, 220870, 221050, 234932, 236666, 236998, 242664, 246760, 254632, 254652, 261581]),
  (0, [11254, 11708, 15286, 48439, 59638, 61116, 63670, 69494, 73005, 73526, 78744, 80758, 81199, 90459, 106839, 117878, 121910, 122145, 123093, 124227, 124495, 126055, 126827, 156406, 156860, 160438, 172534, 174012, 176566, 194300, 205183, 214646, 218678, 220425, 230774, 234806, 236805, 254323]),
  (16, [45382, 47982, 81454, 95814, 111942, 124621, 212806, 224789, 261190]),
  (13, [11688, 43899, 92052, 173992, 257428]),
  (11, [87183, 87939, 89515, 89767]),
  (19, [79565, 97579, 261379]),
  (17, [46150, 47994]),
  (7, [212239]),
  (20, [107668]),
  (21, [113959]),
  (22, [61096])]

end Levine.ChartWalshPrice.SignedPivot6_383
