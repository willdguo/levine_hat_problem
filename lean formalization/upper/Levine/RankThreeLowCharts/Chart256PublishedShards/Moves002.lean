import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move51286 : moveTest 51286 = true := by kernel_check_true
theorem target51286 : target (flat 51286) = 17568 := of_decide_eq_true (by kernel_check_true)
theorem move51287 : moveTest 51287 = true := by kernel_check_true
theorem target51287 : target (flat 51287) = 17575 := of_decide_eq_true (by kernel_check_true)
theorem move51288 : moveTest 51288 = true := by kernel_check_true
theorem target51288 : target (flat 51288) = 17574 := of_decide_eq_true (by kernel_check_true)
theorem move51289 : moveTest 51289 = true := by kernel_check_true
theorem target51289 : target (flat 51289) = 17569 := of_decide_eq_true (by kernel_check_true)
theorem move51290 : moveTest 51290 = true := by kernel_check_true
theorem target51290 : target (flat 51290) = 17568 := of_decide_eq_true (by kernel_check_true)
theorem move51291 : moveTest 51291 = true := by kernel_check_true
theorem target51291 : target (flat 51291) = 17576 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart256
