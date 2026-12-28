import Levine.ChartWalshData.SignedPivot6_233TinyBatched.Batch060

namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk65_7_ok : Payments.check rotation6 scheme65 (pool.extend plan 65) [31] paidBulk65_7 = true := by kernel_check_true

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
theorem paidBulk65_7_paid : Payments.Paid rotation6 scheme65 (pool.extend plan 65) paidBulk65_7 :=
  Payments.paid [31] paidBulk65_7_ok

end Levine.ChartWalshPrice.SignedPivot6_233


namespace Levine.ChartWalshPrice.SignedPivot6_233

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
def paidTiny65_8 : Payments.Tiny := [
  (39, [4374, 8469, 10067, 11069, 12565, 12566, 15228, 15534, 16225, 38109, 38739, 50397, 51379, 53230, 53526, 55538, 57134, 57263, 57621, 61717, 61718, 64621, 65442, 65452, 74973, 95453, 96083, 116563, 190773, 190836, 191163, 191226, 204070, 204196, 204202, 204454, 205270, 209366, 211773, 211836, 221103, 221166, 257385, 257637, 261413, 261476, 261803, 261866]),
  (56, [86743, 90389, 90839, 94485, 103127, 106773, 107223, 110869, 139734, 143767, 143830, 147926, 150463, 150526, 151211, 151274, 151959, 152022, 152770, 160962, 205207, 213399, 213462, 214210, 217558, 217794, 219835, 219898, 222402, 225986, 246466, 254658]),
  (28, [14461, 15282, 52159, 56252, 56318, 63678, 64318, 64369, 141689, 141941, 145718, 145844, 148696, 173912, 176535, 186810, 187062, 258188, 258818, 259266, 259916]),
  (27, [12140, 16173, 21698, 46924, 52450, 56483, 62658, 63308, 141132, 181442, 184727, 193752, 194392, 209666, 222424, 223064, 249996])]

end Levine.ChartWalshPrice.SignedPivot6_233
