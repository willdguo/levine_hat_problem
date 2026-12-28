import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch014

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny51_9_ok : Payments.tinyCheck 6 scheme51 (pool.extend plan 51) paidTiny51_9 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidTiny51_9_paid : Payments.Paid rotation6 scheme51 (pool.extend plan 51) (Payments.tinyMask paidTiny51_9) :=
  Payments.tinyPaid paidTiny51_9 paidTiny51_9_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny51_10 : Payments.Tiny := [
  (38, [13526, 50370, 78274, 86722, 90371, 90389, 90562, 90839, 96070, 96086, 102850, 106755, 110869, 114886, 115138, 150005, 175465, 182102, 223861, 224615]),
  (48, [144792, 152792, 152984, 177560, 178008, 185752, 189656, 190296, 210328, 218328, 218520, 243096, 243544, 251288, 255192, 255832]),
  (5, [5964, 58562, 63308, 69772, 70402, 83138, 86786, 106966, 107714, 110732, 111062, 112460]),
  (6, [46936, 59224, 86424, 87256, 124120, 156888, 157528, 210776, 251096]),
  (41, [6093, 24547, 50374, 63427, 82587, 90444, 95046, 100182, 226518]),
  (40, [50369, 55105, 58561, 59201, 87233, 96065, 99521, 112449]),
  (42, [94488, 95363, 97899, 108483, 159333, 239993]),
  (43, [24295, 98025, 141121, 181441, 183293, 257903]),
  (44, [141142, 181462, 227158, 234710, 235350]),
  (54, [189633, 190273, 191359, 218305, 243521]),
  (47, [181442, 185538, 222402, 226498]),
  (9, [145240, 185560, 222424, 223064]),
  (7, [53912, 61720, 61783]),
  (46, [91267, 106903, 108364]),
  (8, [9997, 57495, 82263]),
  (49, [62850, 63234, 106711]),
  (51, [23791, 226497, 227137]),
  (45, [158071, 216549]),
  (50, [25816, 79704]),
  (30, [249837]),
  (10, [103127]),
  (11, [62604]),
  (12, [128198]),
  (13, [67404])]

end Levine.ChartWalshPrice.SignedPivot6_233
