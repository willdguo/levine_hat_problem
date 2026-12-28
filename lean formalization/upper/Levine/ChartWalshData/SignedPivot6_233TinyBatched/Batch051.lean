import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch050

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk57_5_ok : Payments.check rotation6 scheme57 (pool.extend plan 57) [59] paidBulk57_5 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk57_5_paid : Payments.Paid rotation6 scheme57 (pool.extend plan 57) paidBulk57_5 :=
  Payments.paid [59] paidBulk57_5_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny57_6 : Payments.Tiny := [
  (42, [9681, 13703, 13777, 21963, 53330, 53457, 53458, 54737, 54802, 57425, 57435, 63027, 83409, 86225, 87505, 87516, 90322, 91657, 103837, 103900, 107525, 107793, 107909, 107985, 121778, 121783, 123932, 124436, 124468, 125682, 125812, 154321, 210396, 239141, 240470, 240500, 246770, 248534, 248562]),
  (0, [9423, 20571, 21466, 21711, 21850, 46735, 62426, 62810, 63036, 65312, 83357, 83599, 84862, 107727, 108052, 109173, 120015, 193765, 210362, 218319, 218666, 240342, 246774, 248662]),
  (57, [13276, 13532, 54663, 62428, 62684, 62853, 62985, 62987, 83467, 107409, 107911, 111505, 111889, 112081, 189906, 209244, 247250]),
  (28, [154257, 194972, 195228, 196828, 197468, 210321, 211218, 211346, 248402, 248530, 254161]),
  (56, [62994, 74780, 82129, 82130, 82833, 83335, 86929, 91164, 107548]),
  (43, [16284, 57234, 62469, 124363]),
  (66, [211292, 211548]),
  (67, [64668, 65298]),
  (68, [91356, 107740]),
  (18, [61521]),
  (5, [50641]),
  (41, [61522])]

end Levine.ChartWalshPrice.SignedPivot6_233
