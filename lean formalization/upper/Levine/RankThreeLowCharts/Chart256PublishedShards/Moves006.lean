import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move51310 : moveTest 51310 = true := by kernel_check_true
theorem target51310 : target (flat 51310) = 17565 := of_decide_eq_true (by kernel_check_true)
theorem move51311 : moveTest 51311 = true := by kernel_check_true
theorem target51311 : target (flat 51311) = 17571 := of_decide_eq_true (by kernel_check_true)
theorem move51312 : moveTest 51312 = true := by kernel_check_true
theorem target51312 : target (flat 51312) = 17564 := of_decide_eq_true (by kernel_check_true)
theorem move51313 : moveTest 51313 = true := by kernel_check_true
theorem target51313 : target (flat 51313) = 17577 := of_decide_eq_true (by kernel_check_true)
theorem move51314 : moveTest 51314 = true := by kernel_check_true
theorem target51314 : target (flat 51314) = 17571 := of_decide_eq_true (by kernel_check_true)
theorem move51315 : moveTest 51315 = true := by kernel_check_true
theorem target51315 : target (flat 51315) = 17565 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart256
