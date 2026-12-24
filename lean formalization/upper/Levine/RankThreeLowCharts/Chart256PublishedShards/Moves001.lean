import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move51280 : moveTest 51280 = true := by kernel_check_true
theorem target51280 : target (flat 51280) = 17569 := of_decide_eq_true (by kernel_check_true)
theorem move51281 : moveTest 51281 = true := by kernel_check_true
theorem target51281 : target (flat 51281) = 17576 := of_decide_eq_true (by kernel_check_true)
theorem move51282 : moveTest 51282 = true := by kernel_check_true
theorem target51282 : target (flat 51282) = 17570 := of_decide_eq_true (by kernel_check_true)
theorem move51283 : moveTest 51283 = true := by kernel_check_true
theorem target51283 : target (flat 51283) = 17564 := of_decide_eq_true (by kernel_check_true)
theorem move51284 : moveTest 51284 = true := by kernel_check_true
theorem target51284 : target (flat 51284) = 17566 := of_decide_eq_true (by kernel_check_true)
theorem move51285 : moveTest 51285 = true := by kernel_check_true
theorem target51285 : target (flat 51285) = 17578 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart256
