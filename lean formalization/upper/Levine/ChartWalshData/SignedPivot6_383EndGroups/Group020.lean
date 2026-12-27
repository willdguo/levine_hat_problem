import Levine.ChartWalshData.SignedPivot6_383EndGroups.Group019

namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk56_2_ok : Payments.check rotation6 scheme56 (pool.extend plan 56) [10] paidBulk56_2 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk56_2_paid : Payments.Paid rotation6 scheme56 (pool.extend plan 56) paidBulk56_2 :=
  Payments.paid [10] paidBulk56_2_ok

end Levine.ChartWalshPrice.SignedPivot6_383


namespace Levine.ChartWalshPrice.SignedPivot6_383

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny56_3 : Payments.Tiny := [
  (1, [9546, 10783, 10807, 12106, 13114, 13935, 14943, 16138, 21642, 21707, 23478, 23543, 34167, 34762, 34813, 34965, 34999, 36309, 36682, 36703, 57783, 58984, 59669, 59679, 60490, 61130, 65931, 65951, 65994, 66223, 67526, 67578, 68554, 68598, 69039, 69279, 69303, 69366, 70056, 70077, 70111, 70455, 71215, 71278, 71279, 71287, 71558, 71592, 71593, 71656, 71946, 71967, 72586, 72597, 72630, 73199, 73357, 73420, 73421, 73429, 73439, 73482, 73483, 73546]),
  (1, [94218, 95087, 95785, 95802, 95848, 96175, 96238, 96394, 96778, 97931, 97994, 98061, 98124, 98133, 98143, 98167, 119434, 120970, 122335, 122359, 131733, 131743, 132426, 133066, 156437, 156471, 156874, 158647, 158794, 158824, 172063, 172087, 172150, 173239, 173302, 173386, 173397, 173430, 174011, 174047, 174074, 174458, 175125, 175151, 175188, 175607, 175883, 175897, 175903, 175946, 175960, 175997, 176182, 176247, 177462, 179978, 180043, 180063, 180639, 180663, 181450, 184010, 184799, 185482])]

end Levine.ChartWalshPrice.SignedPivot6_383
