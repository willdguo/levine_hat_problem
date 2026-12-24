import Levine.RankThreeLowCharts.SharedListed
import Levine.RankThreeLowCharts.Replay0512

namespace Levine.RankThreeLowCharts.Chart512
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

theorem move80436 : moveTest 80436 = true := by kernel_check_true
theorem target80436 : target (flat 80436) = 30815 := of_decide_eq_true (by kernel_check_true)
theorem move80437 : moveTest 80437 = true := by kernel_check_true
theorem target80437 : target (flat 80437) = 30803 := of_decide_eq_true (by kernel_check_true)
theorem move80438 : moveTest 80438 = true := by kernel_check_true
theorem target80438 : target (flat 80438) = 30802 := of_decide_eq_true (by kernel_check_true)
theorem move80439 : moveTest 80439 = true := by kernel_check_true
theorem target80439 : target (flat 80439) = 30789 := of_decide_eq_true (by kernel_check_true)
theorem move80440 : moveTest 80440 = true := by kernel_check_true
theorem target80440 : target (flat 80440) = 30801 := of_decide_eq_true (by kernel_check_true)
theorem move80441 : moveTest 80441 = true := by kernel_check_true
theorem target80441 : target (flat 80441) = 30817 := of_decide_eq_true (by kernel_check_true)

end Levine.RankThreeLowCharts.Chart512
