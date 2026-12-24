import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move51298 : moveTest 51298 = true := by kernel_check_true
theorem target51298 : target (flat 51298) = 17576 := of_decide_eq_true (by kernel_check_true)
theorem move51299 : moveTest 51299 = true := by kernel_check_true
theorem target51299 : target (flat 51299) = 17575 := of_decide_eq_true (by kernel_check_true)
theorem move51300 : moveTest 51300 = true := by kernel_check_true
theorem target51300 : target (flat 51300) = 17577 := of_decide_eq_true (by kernel_check_true)
theorem move51301 : moveTest 51301 = true := by kernel_check_true
theorem target51301 : target (flat 51301) = 17577 := of_decide_eq_true (by kernel_check_true)
theorem move51302 : moveTest 51302 = true := by kernel_check_true
theorem target51302 : target (flat 51302) = 17572 := of_decide_eq_true (by kernel_check_true)
theorem move51303 : moveTest 51303 = true := by kernel_check_true
theorem target51303 : target (flat 51303) = 17572 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart256
