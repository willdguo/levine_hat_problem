import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80448 : moveTest 80448 = true := by kernel_check_true
theorem target80448 : target (flat 80448) = 30804 := of_decide_eq_true (by kernel_check_true)
theorem move80449 : moveTest 80449 = true := by kernel_check_true
theorem target80449 : target (flat 80449) = 30798 := of_decide_eq_true (by kernel_check_true)
theorem move80450 : moveTest 80450 = true := by kernel_check_true
theorem target80450 : target (flat 80450) = 30795 := of_decide_eq_true (by kernel_check_true)
theorem move80451 : moveTest 80451 = true := by kernel_check_true
theorem target80451 : target (flat 80451) = 30802 := of_decide_eq_true (by kernel_check_true)
theorem move80452 : moveTest 80452 = true := by kernel_check_true
theorem target80452 : target (flat 80452) = 30788 := of_decide_eq_true (by kernel_check_true)
theorem move80453 : moveTest 80453 = true := by kernel_check_true
theorem target80453 : target (flat 80453) = 30816 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
