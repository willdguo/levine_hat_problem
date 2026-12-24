import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move51304 : moveTest 51304 = true := by kernel_check_true
theorem target51304 : target (flat 51304) = 17570 := of_decide_eq_true (by kernel_check_true)
theorem move51305 : moveTest 51305 = true := by kernel_check_true
theorem target51305 : target (flat 51305) = 17578 := of_decide_eq_true (by kernel_check_true)
theorem move51306 : moveTest 51306 = true := by kernel_check_true
theorem target51306 : target (flat 51306) = 17571 := of_decide_eq_true (by kernel_check_true)
theorem move51307 : moveTest 51307 = true := by kernel_check_true
theorem target51307 : target (flat 51307) = 17573 := of_decide_eq_true (by kernel_check_true)
theorem move51308 : moveTest 51308 = true := by kernel_check_true
theorem target51308 : target (flat 51308) = 17564 := of_decide_eq_true (by kernel_check_true)
theorem move51309 : moveTest 51309 = true := by kernel_check_true
theorem target51309 : target (flat 51309) = 17577 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart256
