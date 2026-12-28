import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch032

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk53_2_ok : Payments.check rotation6 scheme53 (pool.extend plan 53) [1] paidBulk53_2 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk53_2_paid : Payments.Paid rotation6 scheme53 (pool.extend plan 53) paidBulk53_2 :=
  Payments.paid [1] paidBulk53_2_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny53_3 : Payments.Tiny := [
  (57, [13085, 21147, 21180, 25243, 25373, 28524, 61284, 88511, 119451, 123547, 156311, 156439, 157004, 172439, 172821, 172951, 173388, 173510, 174022, 174427, 174452, 174460, 174491, 176039, 180631, 180891, 181702, 182214, 189079, 201356, 201367, 201478, 201495, 204635, 204699, 217740, 225947, 226054, 234124, 234135, 234148, 234246, 242071, 250263, 250508, 250775, 258822, 258837]),
  (56, [13106, 28394, 90901, 111381, 111402, 113591, 125170, 181954, 182485, 182514, 183189, 183727, 184042, 189207, 190146, 201514, 201522, 234263, 236949, 237269]),
  (61, [218818, 218828, 226636, 227010, 234818, 235212, 243010, 243020]),
  (60, [88280, 89816, 113496, 114008])]

end Levine.ChartWalshPrice.SignedPivot6_233
